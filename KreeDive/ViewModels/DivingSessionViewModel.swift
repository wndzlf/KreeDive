import Foundation
import WatchConnectivity

class DivingSessionViewModel: NSObject, ObservableObject {
    @Published var sessions: [DivingSession] = []
    @Published var activeSession: DivingSession?
    
    private var session: WCSession?
    
    override init() {
        super.init()
        setupWatchConnectivity()
        loadSavedSessions()
    }
    
    private func setupWatchConnectivity() {
        if WCSession.isSupported() {
            session = WCSession.default
            session?.delegate = self
            session?.activate()
        }
    }
    
    private func loadSavedSessions() {
        // TODO: CoreData나 다른 저장소에서 이전 세션들을 로드
        // 임시로 샘플 데이터 사용
        sessions = [DivingSession.sampleData]
    }
    
    func saveSession(_ session: DivingSession) {
        sessions.append(session)
        // TODO: 세션 저장 구현
    }
}

// MARK: - WCSessionDelegate
extension DivingSessionViewModel: WCSessionDelegate {
    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {
        if let error = error {
            print("WCSession 활성화 실패: \(error.localizedDescription)")
            return
        }
        print("WCSession 활성화 상태: \(activationState.rawValue)")
    }
    
    func sessionDidBecomeInactive(_ session: WCSession) {
        print("WCSession 비활성화")
    }
    
    func sessionDidDeactivate(_ session: WCSession) {
        // iOS에서 워치 세션이 비활성화되면 새로운 세션을 활성화
        WCSession.default.activate()
    }
    
    func session(_ session: WCSession, didReceiveMessage message: [String : Any]) {
        // 워치에서 받은 실시간 데이터 처리
        DispatchQueue.main.async {
            if let depth = message["depth"] as? Double {
                self.activeSession?.currentDepth = depth
            }
            if let maxDepth = message["maxDepth"] as? Double {
                self.activeSession?.maxDepth = maxDepth
            }
            if let temperature = message["temperature"] as? Double {
                self.activeSession?.waterTemperature = temperature
            }
            if let heartRate = message["heartRate"] as? Double {
                self.activeSession?.heartRate = heartRate
            }
            if let duration = message["duration"] as? TimeInterval {
                self.activeSession?.divingDuration = duration
            }
        }
    }
} 