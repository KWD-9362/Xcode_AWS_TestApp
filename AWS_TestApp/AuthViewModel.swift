import Foundation
import Amplify
import Combine
import AWSCognitoAuthPlugin

class AuthViewModel: ObservableObject {
    @Published var isSignedIn: Bool = false
    @Published var username: String? = nil
    @Published var errorMessage: String? = nil
    private var cancellables = Set<AnyCancellable>()

    init() {
        checkAuthStatus()
    }

    func checkAuthStatus() {
        Amplify.Auth.fetchAuthSession { [weak self] (result: Result<AuthSession, AuthError>) in
            DispatchQueue.main.async {
                switch result {
                case .success(let session):
                    self?.isSignedIn = session.isSignedIn
                case .failure(let error):
                    self?.isSignedIn = false
                    self?.errorMessage = error.errorDescription
                }
            }
        }
    }

    func signIn(username: String, password: String) {
        Amplify.Auth.signIn(username: username, password: password) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let signInResult):
                    self?.isSignedIn = signInResult.isSignedIn
                    self?.username = username
                case .failure(let error):
                    self?.isSignedIn = false
                    self?.errorMessage = error.errorDescription
                }
            }
        }
    }

    func signOut() {
        Amplify.Auth.signOut { [weak self] error in
            DispatchQueue.main.async {
                if let error = error {
                    self?.errorMessage = error.errorDescription
                } else {
                    self?.isSignedIn = false
                    self?.username = nil
                }
            }
        }
    }
}
