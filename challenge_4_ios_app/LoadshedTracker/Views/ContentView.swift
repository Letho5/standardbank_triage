import SwiftUI

/// Main app view with tab navigation
struct ContentView: View {
    
    var body: some View {
        TabView {
            ScheduleListView()
                .tabItem {
                    Label("Areas", systemImage: "map")
                }
            
            FavouritesView()
                .tabItem {
                    Label("Favourites", systemImage: "star.fill")
                }
        }
    }
}

/// Shows only favourite areas
struct FavouritesView: View {
    // BUG 5b: Using @StateObject here creates a NEW instance of the ViewModel
    // that's separate from the one in ScheduleListView.
    // Favourites added in ScheduleListView won't appear here because
    // this is a different ViewModel instance with its own state.
    @StateObject private var viewModel = ScheduleViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.areas.isEmpty {
                    VStack(spacing: 16) {
                        ProgressView()
                        Text("Loading areas...")
                            .foregroundStyle(.secondary)
                    }
                } else {
                    let favouriteAreas = viewModel.areas.filter { viewModel.isFavourite(areaId: $0.id) }
                    
                    if favouriteAreas.isEmpty {
                        ContentUnavailableView(
                            "No Favourites",
                            systemImage: "star.slash",
                            description: Text("Tap the star icon on any area to add it to your favourites.")
                        )
                    } else {
                        List(favouriteAreas) { area in
                            NavigationLink(destination: AreaDetailView(area: area)) {
                                AreaRowView(area: area, isFavourite: true)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Favourites")
            .onAppear {
                viewModel.loadAreas()
            }
        }
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}
