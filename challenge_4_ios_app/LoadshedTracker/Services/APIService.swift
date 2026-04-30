import Foundation

/// Service responsible for fetching load shedding data
/// Currently uses bundled mock data, but designed to be swapped for a real API
class APIService {
    
    static let shared = APIService()
    
    private init() {}
    
    /// Fetch all areas from the data source
    func fetchAreas(completion: @escaping (Result<[Area], Error>) -> Void) {
        // Simulate network delay
        DispatchQueue.global(qos: .background).asyncAfter(deadline: .now() + 0.5) {
            guard let url = Bundle.main.url(forResource: "schedules", withExtension: "json") else {
                completion(.failure(APIError.fileNotFound))
                return
            }
            
            do {
                let data = try Data(contentsOf: url)
                
                // BUG 4: The JSON uses snake_case keys (e.g., "area_id", "last_updated")
                // but the Swift models use camelCase properties.
                // Missing: decoder.keyDecodingStrategy = .convertFromSnakeCase
                // This causes a decoding failure — all data comes back nil/empty
                let decoder = JSONDecoder()
                let response = try decoder.decode(APIResponse.self, from: data)
                
                // BUG 2: Calling completion on background thread
                // The ViewModel will update @Published properties from here,
                // which triggers SwiftUI view updates off the main thread
                completion(.success(response.areas))
            } catch {
                completion(.failure(error))
            }
        }
    }
    
    /// Fetch schedule for a specific area
    func fetchSchedule(for areaId: String, completion: @escaping (Result<Schedule, Error>) -> Void) {
        DispatchQueue.global(qos: .background).asyncAfter(deadline: .now() + 0.3) {
            guard let url = Bundle.main.url(forResource: "schedules", withExtension: "json") else {
                completion(.failure(APIError.fileNotFound))
                return
            }
            
            do {
                let data = try Data(contentsOf: url)
                let decoder = JSONDecoder()
                // BUG 4 continued: same missing keyDecodingStrategy
                let response = try decoder.decode(APIResponse.self, from: data)
                
                if let schedule = response.schedules.first(where: { $0.areaId == areaId }) {
                    // BUG 2 continued: completion called on background thread
                    completion(.success(schedule))
                } else {
                    completion(.failure(APIError.scheduleNotFound))
                }
            } catch {
                completion(.failure(error))
            }
        }
    }
}

// MARK: - Supporting Types

struct APIResponse: Codable {
    let areas: [Area]
    let schedules: [Schedule]
}

enum APIError: LocalizedError {
    case fileNotFound
    case scheduleNotFound
    case decodingFailed
    
    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "Could not find the data file. Please reinstall the app."
        case .scheduleNotFound:
            return "No schedule found for this area."
        case .decodingFailed:
            return "Failed to read schedule data. The format may have changed."
        }
    }
}
