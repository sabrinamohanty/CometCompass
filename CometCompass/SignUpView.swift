import SwiftUI
import FirebaseAuth

struct SignUpView: View {

    @Environment(\.dismiss) private var dismiss

    @State private var firstName = ""
    @State private var lastName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var message: String?
    @State private var isCreating = false

    var body: some View {
        VStack(spacing: 20) {

            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .font(.title2)
                        .foregroundColor(.black)
                }
                Spacer()
                Text("Create Account")
                    .font(.headline)
                Spacer()
                Spacer().frame(width: 24)
            }
            .padding()
            .background(Color.orange)

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {

                    groupField("First Name", text: $firstName)
                    groupField("Last Name", text: $lastName)
                    groupField("Email", text: $email, keyboard: .emailAddress)

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Password")
                        SecureField("Enter password", text: $password)
                            .textInputAutocapitalization(.never)
                            .disableAutocorrection(true)
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(8)
                    }

                    VStack(alignment: .leading, spacing: 4) {
                        Text("Confirm Password")
                        SecureField("Re-enter password", text: $confirmPassword)
                            .textInputAutocapitalization(.never)
                            .disableAutocorrection(true)
                            .padding()
                            .background(Color.gray.opacity(0.1))
                            .cornerRadius(8)
                    }

                    if let message = message {
                        Text(message)
                            .font(.footnote)
                            .foregroundColor(message.contains("created") ? .green : .red)
                            .padding(.top, 4)
                    }

                    Button(action: handleSignUp) {
                        if isCreating {
                            ProgressView()
                                .tint(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                        } else {
                            Text("Sign Up")
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                                .padding()
                        }
                    }
                    .background(Color.orange)
                    .foregroundColor(.black)
                    .cornerRadius(10)
                    .disabled(isCreating)
                }
                .padding()
            }
        }
        .ignoresSafeArea(edges: .top)
    }

    private func groupField(_ label: String,
                            text: Binding<String>,
                            keyboard: UIKeyboardType = .default) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
            TextField(label, text: text)
                .keyboardType(keyboard)
                .textInputAutocapitalization(.never)
                .disableAutocorrection(true)
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(8)
        }
    }

    private func handleSignUp() {
        message = nil

        guard !firstName.isEmpty,
              !lastName.isEmpty,
              !email.isEmpty,
              !password.isEmpty,
              !confirmPassword.isEmpty else {
            message = "Please fill in all fields."
            return
        }

        guard password == confirmPassword else {
            message = "Passwords do not match."
            return
        }

        guard password.count >= 6 else {
            message = "Password should be at least 6 characters."
            return
        }

        isCreating = true

        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            DispatchQueue.main.async {
                self.isCreating = false

                if let error = error {
                    self.message = prettify(error: error)
                } else {
                    self.message = "Account created! You can now log in."

                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                        self.dismiss()
                    }
                }
            }
        }
    }

    private func prettify(error: Error) -> String {
        let nsError = error as NSError

        switch nsError.code {
        case AuthErrorCode.emailAlreadyInUse.rawValue:
            return "An account with this email already exists."
        case AuthErrorCode.invalidEmail.rawValue:
            return "Please enter a valid email address."
        case AuthErrorCode.weakPassword.rawValue:
            return "Password is too weak. Try a stronger one."
        default:
            return nsError.localizedDescription
        }
    }
}

#Preview {
    SignUpView()
}
