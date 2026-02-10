import Foundation
import Combine

@MainActor
class HomeViewModel: ObservableObject {
    @Published var notes: [Note] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    
    private let authService = AuthService.shared // We'll implement this next
    
    func loadNotes() async {
        guard let token = await authService.session?.accessToken else {
            self.errorMessage = "Not signed in"
            return
        }
        
        self.isLoading = true
        self.errorMessage = nil
        
        do {
            self.notes = try await APIService.shared.fetchNotes(token: token)
        } catch {
            self.errorMessage = "Failed to load notes: \(error.localizedDescription)"
        }
        
        self.isLoading = false
    }
}
