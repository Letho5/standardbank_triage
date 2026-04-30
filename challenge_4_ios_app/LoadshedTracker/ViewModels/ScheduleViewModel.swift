import Foundation
import Combine

/// ViewModel managing the load shedding schedule data and user interactions
class ScheduleViewModel: ObservableObject {
    
    @Published var areas: [Area] = []
    @Published var selectedSchedule: Schedule?
    @Published var favouriteIds: [String] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let apiService = APIService.shared
    private let storageService = StorageService.shared
    
    // BUG 1: Strong reference cycle — this closure captures `self` strongly
    // and is stored as a property on `self`, creating a retain cycle.
    // The ViewModel will never be deallocated, causing a memory leak.
    private var onDataLoaded: (() -> Void)?
    
    init() {
        // BUG 1 continued: Assigning a closure that captures `self` strongly
        // Since `onDataLoaded` is a stored property of `self`, this creates:
        // self -> onDataLoaded -> self (retain cycle)
        self.onDataLoaded = {
            print("Data loaded! Found \(self.areas.count) areas.")
            self.updateFavourites()
        }
        
        loadFavourites()
    }
    
    /// Load all areas from the API
    func loadAreas() {
        isLoading = true
        errorMessage = nil
        
        apiService.fetchAreas { [self] result in
            // BUG 2 (from APIService): This completion handler is called on a
            // background thread, but we're updating @Published properties here.
            // SwiftUI requires UI updates on the main thread.
            switch result {
            case .success(let fetchedAreas):
                self.areas = fetchedAreas
                self.isLoading = false
                self.onDataLoaded?()
                
            case .failure(let error):
                self.errorMessage = error.localizedDescription
                self.isLoading = false
                print("Failed to load areas: \(error)")
            }
        }
    }
    
    /// Load schedule for a specific area
    func loadSchedule(for areaId: String) {
        isLoading = true
        
        apiService.fetchSchedule(for: areaId) { [self] result in
            switch result {
            case .success(let schedule):
                self.selectedSchedule = schedule
                self.isLoading = false
                
            case .failure(let error):
                self.errorMessage = error.localizedDescription
                self.isLoading = false
            }
        }
    }
    
    /// Toggle favourite status for an area
    func toggleFavourite(areaId: String) {
        let isFav = storageService.toggleFavourite(areaId: areaId)
        if isFav {
            favouriteIds.append(areaId)
        } else {
            favouriteIds.removeAll { $0 == areaId }
        }
    }
    
    /// Check if an area is favourited
    func isFavourite(areaId: String) -> Bool {
        return favouriteIds.contains(areaId)
    }
    
    // MARK: - Private
    
    private func loadFavourites() {
        favouriteIds = storageService.getFavourites()
    }
    
    private func updateFavourites() {
        // Refresh favourites after data loads
        favouriteIds = storageService.getFavourites()
    }
}
