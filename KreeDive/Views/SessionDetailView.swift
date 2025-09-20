import SwiftUI
import Charts

struct SessionDetailView: View {
    let session: DivingSession
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // 요약 정보
                summarySection
                
                // 수심 그래프 (임시 데이터)
                depthChart
                
                // 심박수 그래프 (임시 데이터)
                heartRateChart
                
                // 상세 정보
                detailsSection
            }
            .padding()
        }
        .navigationTitle("세션 상세")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private var summarySection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("요약")
                .font(.title2)
                .bold()
            
            HStack {
                StatView(title: "최대 수심",
                        value: String(format: "%.1f m", session.maxDepth))
                Divider()
                StatView(title: "평균 수온",
                        value: String(format: "%.1f°C", session.waterTemperature))
                Divider()
                StatView(title: "평균 심박수",
                        value: "\(Int(session.heartRate)) BPM")
            }
        }
        .padding()
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(12)
    }
    
    private var depthChart: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("수심 변화")
                .font(.title2)
                .bold()
            
            // 임시 데이터로 차트 구현
            Chart {
                ForEach(sampleDepthData, id: \.time) { data in
                    LineMark(
                        x: .value("시간", data.time),
                        y: .value("수심", data.depth)
                    )
                    .foregroundStyle(.blue)
                }
            }
            .frame(height: 200)
        }
        .padding()
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(12)
    }
    
    private var heartRateChart: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("심박수 변화")
                .font(.title2)
                .bold()
            
            // 임시 데이터로 차트 구현
            Chart {
                ForEach(sampleHeartRateData, id: \.time) { data in
                    LineMark(
                        x: .value("시간", data.time),
                        y: .value("심박수", data.heartRate)
                    )
                    .foregroundStyle(.red)
                }
            }
            .frame(height: 200)
        }
        .padding()
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(12)
    }
    
    private var detailsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("상세 정보")
                .font(.title2)
                .bold()
            
            VStack(alignment: .leading, spacing: 8) {
                DetailRow(title: "시작 시간", value: formatDate(session.startTime))
                DetailRow(title: "종료 시간", value: session.endTime.map(formatDate) ?? "진행 중")
                DetailRow(title: "총 시간", value: formatDuration(session.divingDuration))
                DetailRow(title: "최대 수심", value: String(format: "%.1f m", session.maxDepth))
                DetailRow(title: "평균 수온", value: String(format: "%.1f°C", session.waterTemperature))
                DetailRow(title: "평균 심박수", value: "\(Int(session.heartRate)) BPM")
            }
        }
        .padding()
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(12)
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .medium
        return formatter.string(from: date)
    }
    
    private func formatDuration(_ duration: TimeInterval) -> String {
        let minutes = Int(duration) / 60
        let seconds = Int(duration) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

struct StatView: View {
    let title: String
    let value: String
    
    var body: some View {
        VStack {
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
            Text(value)
                .font(.headline)
        }
    }
}

struct DetailRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title)
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
        }
    }
}

// 임시 데이터 구조체
private struct DepthData {
    let time: Date
    let depth: Double
}

private struct HeartRateData {
    let time: Date
    let heartRate: Double
}

// 임시 샘플 데이터
private let sampleDepthData: [DepthData] = {
    let now = Date()
    return (0...10).map { i in
        DepthData(
            time: now.addingTimeInterval(TimeInterval(i * 60)),
            depth: Double.random(in: 0...15)
        )
    }
}()

private let sampleHeartRateData: [HeartRateData] = {
    let now = Date()
    return (0...10).map { i in
        HeartRateData(
            time: now.addingTimeInterval(TimeInterval(i * 60)),
            heartRate: Double.random(in: 60...120)
        )
    }
}()

#Preview {
    NavigationView {
        SessionDetailView(session: DivingSession.sampleData)
    }
} 