import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(UIColor.systemGroupedBackground) // Light gray background
                    .ignoresSafeArea()
                
                if viewModel.isLoading {
                    ProgressView()
                } else if let error = viewModel.errorMessage {
                    VStack {
                        Image(systemName: "exclamationmark.triangle")
                            .font(.largeTitle)
                            .foregroundColor(.orange)
                        Text(error)
                            .multilineTextAlignment(.center)
                            .padding()
                        Button("Retry") {
                            Task { await viewModel.loadNotes() }
                        }
                        .buttonStyle(.bordered)
                    }
                } else {
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            ForEach(viewModel.notes) { note in
                                NavigationLink(destination: Text("Detail for \(note.word)")) {
                                    NoteCardView(note: note)
                                        .padding(.horizontal)
                                }
                                .buttonStyle(PlainButtonStyle()) // Remove default link coloring
                            }
                        }
                        .padding(.top)
                    }
                    .refreshable {
                        await viewModel.loadNotes()
                    }
                }
            }
            .navigationTitle("Recently Added")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack {
                        Image(systemName: "flame.fill")
                            .foregroundColor(.orange)
                        Text("\(viewModel.notes.count)")
                            .font(.headline)
                            .foregroundColor(.orange)
                    }
                    .padding(6)
                    .background(Color.orange.opacity(0.1))
                    .cornerRadius(12)
                }
            }
        }
        .task {
            await viewModel.loadNotes()
        }
    }
}
