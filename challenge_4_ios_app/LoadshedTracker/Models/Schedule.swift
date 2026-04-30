import Foundation

/// Represents a load shedding schedule for an area
struct Schedule: Identifiable, Codable {
    let id: String
    let areaId: String
    let slots: [TimeSlot]
    let lastUpdated: String  // ISO 8601 date string
}

/// A single load shedding time slot
struct TimeSlot: Identifiable, Codable {
    let id: String
    let startTime: String   // ISO 8601 datetime string
    let endTime: String     // ISO 8601 datetime string
    let stage: Int
    
    /// Parse the start time into a Date object
    var startDate: Date? {
        // BUG 3: Uses UTC timezone instead of Africa/Johannesburg (SAST, UTC+2)
        // This causes all schedule times to display 2 hours off
        let formatter = ISO8601DateFormatter()
        formatter.timeZone = TimeZone(identifier: "UTC")
        return formatter.date(from: startTime)
    }
    
    /// Parse the end time into a Date object
    var endDate: Date? {
        let formatter = ISO8601DateFormatter()
        formatter.timeZone = TimeZone(identifier: "UTC")
        return formatter.date(from: endTime)
    }
    
    /// Formatted time range for display (e.g., "06:00 - 08:30")
    var displayTimeRange: String {
        guard let start = startDate, let end = endDate else {
            return "Unknown time"
        }
        
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        formatter.timeZone = TimeZone(identifier: "UTC")  // BUG 3 continued: should use local timezone
        
        return "\(formatter.string(from: start)) – \(formatter.string(from: end))"
    }
    
    /// Formatted date for display (e.g., "Mon 15 Jan")
    var displayDate: String {
        guard let start = startDate else { return "Unknown date" }
        
        let formatter = DateFormatter()
        formatter.dateFormat = "EEE d MMM"
        formatter.timeZone = TimeZone(identifier: "UTC")  // BUG 3 continued
        
        return formatter.string(from: start)
    }
    
    /// Whether this slot is currently active
    var isActive: Bool {
        guard let start = startDate, let end = endDate else { return false }
        let now = Date()
        return now >= start && now <= end
    }
    
    /// Whether this slot is in the future
    var isUpcoming: Bool {
        guard let start = startDate else { return false }
        return start > Date()
    }
}
