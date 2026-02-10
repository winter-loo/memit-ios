import Foundation

class APIService {
    static let shared = APIService()
    private let baseURL = "https://memstore.ldd.cool"
    
    private init() {}
    
    enum APIError: Error {
        case invalidURL
        case noData
        case decodingError
        case serverError(Int)
        case authError
    }
    
    func fetchNotes(token: String) async throws -> [Note] {
        guard let url = URL(string: "\(baseURL)/api/note/list") else {
            throw APIError.invalidURL
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse else {
            throw APIError.serverError(0)
        }
        
        guard httpResponse.statusCode == 200 else {
            if httpResponse.statusCode == 401 || httpResponse.statusCode == 403 {
                throw APIError.authError
            }
            throw APIError.serverError(httpResponse.statusCode)
        }
        
        do {
            let notes = try JSONDecoder().decode([Note].self, from: data)
            // Sort by ID descending (newest first), matching Web behavior
            return notes.sorted { $0.id > $1.id }
        } catch {
            print("Decoding error: \(error)")
            throw APIError.decodingError
        }
    }
}
