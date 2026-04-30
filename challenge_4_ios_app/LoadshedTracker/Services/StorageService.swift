import Foundation

/// Service for persisting user preferences (favourite areas)
class StorageService {
    
    static let shared = StorageService()
    
    private let defaults = UserDefaults.standard
    private let favouritesKey = "savedFavourites"
    
    private init() {}
    
    /// Get all favourite area IDs
    func getFavourites() -> [String] {
        // BUG 5: Reading from wrong key — uses "userFavourites" but saves to "savedFavourites"
        // This means favourites are never loaded back after app restart
        return defaults.stringArray(forKey: "userFavourites") ?? []
    }
    
    /// Save an area as a favourite
    func addFavourite(areaId: String) {
        var favourites = getFavourites()
        guard !favourites.contains(areaId) else { return }
        favourites.append(areaId)
        defaults.set(favourites, forKey: favouritesKey)
    }
    
    /// Remove an area from favourites
    func removeFavourite(areaId: String) {
        var favourites = getFavourites()
        favourites.removeAll { $0 == areaId }
        defaults.set(favourites, forKey: favouritesKey)
    }
    
    /// Check if an area is a favourite
    func isFavourite(areaId: String) -> Bool {
        return getFavourites().contains(areaId)
    }
    
    /// Toggle favourite status for an area
    func toggleFavourite(areaId: String) -> Bool {
        if isFavourite(areaId: areaId) {
            removeFavourite(areaId: areaId)
            return false
        } else {
            addFavourite(areaId: areaId)
            return true
        }
    }
}
