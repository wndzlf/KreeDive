import SwiftUI
import Charts

struct DivingSessionView: View {
    @StateObject private var viewModel = DivingSessionViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                if let activeSession = viewModel.activeSession {
                    // 실시간 데이터 표시
                    LiveDataView(session: activeSession)
                } else {
                    // 이전 세션 목록
                    List(viewModel.sessions) { session in
                        NavigationLink(destination: SessionDetailView(session: session)) {
                            SessionRowView(session: session)
                        }
                    }
                }
            }
            .navigationTitle("다이빙 세션")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        // 설정 화면으로 이동
                    }) {
                        Image(systemName: "gear")
                    }
                }
            }
        }
    }
}

struct LiveDataView: View {
    let session: DivingSession
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 현재 수심 카드
                DataCard(title: "현재 수심",
                        value: String(format: "%.1f m", session.currentDepth),
                        icon: "arrow.down.circle.fill",
                        color: .blue)
                
                // 최대 수심 카드
                DataCard(title: "최대 수심",
                        value: String(format: "%.1f m", session.maxDepth),
                        icon: "arrow.down.to.line",
                        color: .purple)
                
                // 수온 카드
                DataCard(title: "수온",
                        value: String(format: "%.1f°C", session.waterTemperature),
                        icon: "thermometer",
                        color: .orange)
                
                // 심박수 카드
                DataCard(title: "심박수",
                        value: "\(Int(session.heartRate)) BPM",
                        icon: "heart.fill",
                        color: .red)
                
                // 다이빙 시간
                DataCard(title: "경과 시간",
                        value: formatDuration(session.divingDuration),
                        icon: "clock.fill",
                        color: .green)
            }
            .padding()
        }
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

struct DataCard: View {
    let title: String
    let value: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                Text(title)
                    .foregroundColor(.secondary)
                Spacer()
            }
            .font(.subheadline)
            
            Text(value)
                .font(.system(size: 34, weight: .bold))
                .foregroundColor(color)
                .padding(.top, 1)
        }
        .padding()
        .background(Color(UIColor.systemBackground))
        .cornerRadius(12)
        .shadow(radius: 2)
    }
}

struct SessionRowView: View {
    let session: DivingSession
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(session.startTime, style: .date)
                .font(.headline)
            HStack {
                Text("최대 수심: \(String(format: "%.1f m", session.maxDepth))")
                Spacer()
                Text("시간: \(formatDuration(session.divingDuration))")
            }
            .font(.subheadline)
            .foregroundColor(.secondary)
        }
        .padding(.vertical, 4)
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

#Preview {
    DivingSessionView()
} 