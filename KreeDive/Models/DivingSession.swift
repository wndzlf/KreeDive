import Foundation

struct DivingSession: Identifiable, Codable {
    let id: UUID
    let startTime: Date
    let endTime: Date?
    var maxDepth: Double
    var currentDepth: Double
    var waterTemperature: Double
    var heartRate: Double
    var divingDuration: TimeInterval
    
    init(id: UUID = UUID(), 
         startTime: Date = Date(),
         endTime: Date? = nil,
         maxDepth: Double = 0.0,
         currentDepth: Double = 0.0,
         waterTemperature: Double = 0.0,
         heartRate: Double = 0.0,
         divingDuration: TimeInterval = 0.0) {
        self.id = id
        self.startTime = startTime
        self.endTime = endTime
        self.maxDepth = maxDepth
        self.currentDepth = currentDepth
        self.waterTemperature = waterTemperature
        self.heartRate = heartRate
        self.divingDuration = divingDuration
    }
}

// MARK: - Sample Data
extension DivingSession {
    static var sampleData: DivingSession {
        DivingSession(
            maxDepth: 15.5,
            currentDepth: 10.2,
            waterTemperature: 24.5,
            heartRate: 72.0,
            divingDuration: 120.0
        )
    }
} 