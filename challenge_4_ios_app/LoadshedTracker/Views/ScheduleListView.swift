import SwiftUI

/// Main list view showing all areas with their current load shedding stage
struct ScheduleListView: View {
    @StateObject private var viewModel = ScheduleViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.areas.isEmpty {
                    VStack(spacing: 16) {
                        ProgressView()
                            .scaleEffect(1.5)
                        Text("Loading areas...")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                } else if let error = viewModel.errorMessage {
                    VStack(spacing: 16) {
                        Image(systemName: "exclamationmark.triangle")
                            .font(.largeTitle)
                            .foregroundStyle(.orange)
                        Text("Something went wrong")
                            .font(.headline)
                        Text(error)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                        Button("Try Again") {
                            viewModel.loadAreas()
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .padding()
                } else if viewModel.areas.isEmpty {
                    ContentUnavailableView(
                        "No Areas Found",
                        systemImage: "mappin.slash",
                        description: Text("No load shedding areas are available.")
                    )
                } else {
                    List(viewModel.areas) { area in
                        NavigationLink(destination: AreaDetailView(area: area)) {
                            AreaRowView(
                                area: area,
                                isFavourite: viewModel.isFavourite(areaId: area.id)
                            )
                        }
                        .swipeActions(edge: .trailing) {
                            Button {
                                viewModel.toggleFavourite(areaId: area.id)
                            } label: {
                                Label(
                                    viewModel.isFavourite(areaId: area.id) ? "Unfavourite" : "Favourite",
                                    systemImage: viewModel.isFavourite(areaId: area.id) ? "star.slash" : "star.fill"
                                )
                            }
                            .tint(.yellow)
                        }
                    }
                }
            }
            .navigationTitle("Load Shedding")
            .onAppear {
                if viewModel.areas.isEmpty {
                    viewModel.loadAreas()
                }
            }
            .refreshable {
                viewModel.loadAreas()
            }
        }
    }
}

/// Row view for a single area in the list
struct AreaRowView: View {
    let area: Area
    let isFavourite: Bool
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(area.name)
                        .font(.headline)
                    if isFavourite {
                        Image(systemName: "star.fill")
                            .font(.caption)
                            .foregroundStyle(.yellow)
                    }
                }
                Text("\(area.municipality), \(area.province)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            
            Spacer()
            
            // Stage badge
            Text(area.stageDescription)
                .font(.caption)
                .fontWeight(.semibold)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(stageColor.opacity(0.2))
                .foregroundStyle(stageColor)
                .clipShape(Capsule())
        }
        .padding(.vertical, 4)
    }
    
    private var stageColor: Color {
        switch area.stage {
        case 0: return .green
        case 1...2: return .yellow
        case 3...4: return .orange
        case 5...6: return .red
        default: return .purple
        }
    }
}

// MARK: - Preview

#Preview {
    ScheduleListView()
}
