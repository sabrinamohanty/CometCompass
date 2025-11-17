import SwiftUI
import FirebaseAuth

struct LoginView: View {

    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isLoggingIn: Bool = false
    @State private var loginError: String?
    @State private var navigateToDashboard: Bool = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {

                Text("Comet Compass")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top, 60)

                VStack(alignment: .leading, spacing: 4) {
                    Text("Email")
                        .font(.subheadline)
                    TextField("name@utdallas.edu", text: $email)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.emailAddress)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(8)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text("Password")
                        .font(.subheadline)
                    SecureField("Enter password", text: $password)
                        .textInputAutocapitalization(.never)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(8)
                }

                if let error = loginError {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.footnote)
                        .multilineTextAlignment(.center)
                }

                Button(action: handleLogin) {
                    if isLoggingIn {
                        ProgressView()
                            .tint(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                    } else {
                        Text("Log In")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                }
                .background(Color.orange)
                .foregroundColor(.black)
                .cornerRadius(10)
                .disabled(isLoggingIn)

                HStack {
                    Rectangle().frame(height: 1).foregroundColor(.gray.opacity(0.4))
                    Text("OR")
                        .font(.caption)
                        .foregroundColor(.gray)
                    Rectangle().frame(height: 1).foregroundColor(.gray.opacity(0.4))
                }

                VStack(spacing: 8) {
                    NavigationLink {
                        SignUpView()
                    } label: {
                        Text("Don’t have an account? Sign up")
                            .font(.subheadline)
                            .foregroundColor(.blue)
                    }

                    NavigationLink {
                        ForgotPasswordView()
                    } label: {
                        Text("Forgot password?")
                            .font(.subheadline)
                            .foregroundColor(.blue)
                    }
                }

                Spacer()

                NavigationLink(
                    destination: DashboardView(),
                    isActive: $navigateToDashboard
                ) {
                    EmptyView()
                }
                .hidden()
            }
            .padding(.horizontal, 24)
        }
    }

    private func handleLogin() {
        loginError = nil

        guard !email.isEmpty, !password.isEmpty else {
            loginError = "Please enter both email and password."
            return
        }

        isLoggingIn = true

        Auth.auth().signIn(withEmail: email, password: password) { authResult, error in
            DispatchQueue.main.async {
                self.isLoggingIn = false

                if let error = error {
                    self.loginError = prettify(error: error)
                } else {
                    self.navigateToDashboard = true
                }
            }
        }
    }

    private func prettify(error: Error) -> String {
        let nsError = error as NSError

        switch nsError.code {
        case AuthErrorCode.invalidEmail.rawValue:
            return "Please enter a valid email address."
        case AuthErrorCode.wrongPassword.rawValue:
            return "Incorrect password. Please try again."
        case AuthErrorCode.userNotFound.rawValue:
            return "No account found with this email."
        case AuthErrorCode.networkError.rawValue:
            return "Network error. Please check your connection."
        default:
            return nsError.localizedDescription
        }
    }
}

#Preview {
    LoginView()
}
