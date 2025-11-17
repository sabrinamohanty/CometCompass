import SwiftUI
import FirebaseAuth

struct ForgotPasswordView: View {

    @Environment(\.dismiss) private var dismiss

    @State private var email: String = ""
    @State private var infoMessage: String?
    @State private var isSending: Bool = false

    var body: some View {
        VStack(spacing: 20) {

            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .font(.title2)
                        .foregroundColor(.black)
                }
                Spacer()
                Text("Reset Password")
                    .font(.headline)
                Spacer()
                Spacer().frame(width: 24)
            }
            .padding()
            .background(Color.orange)

            Spacer().frame(height: 20)

            VStack(alignment: .leading, spacing: 16) {
                Text("Enter the email associated with your account. We’ll send you a reset link.")
                    .font(.subheadline)

                TextField("name@utdallas.edu", text: $email)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.emailAddress)
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(8)

                if let infoMessage = infoMessage {
                    Text(infoMessage)
                        .font(.footnote)
                        .foregroundColor(infoMessage.contains("sent") ? .green : .red)
                }

                Button(action: handleSendReset) {
                    if isSending {
                        ProgressView()
                            .tint(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                    } else {
                        Text("Send Reset Link")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                }
                .background(Color.orange)
                .foregroundColor(.black)
                .cornerRadius(10)
                .disabled(isSending)
            }
            .padding()

            Spacer()
        }
        .ignoresSafeArea(edges: .top)
    }

    private func handleSendReset() {
        guard !email.isEmpty else {
            infoMessage = "Please enter your email."
            return
        }

        isSending = true
        infoMessage = nil

        Auth.auth().sendPasswordReset(withEmail: email) { error in
            DispatchQueue.main.async {
                self.isSending = false

                if let error = error {
                    let nsError = error as NSError
                    if nsError.code == AuthErrorCode.invalidEmail.rawValue {
                        self.infoMessage = "Please enter a valid email."
                    } else if nsError.code == AuthErrorCode.userNotFound.rawValue {
                        
                        self.infoMessage = "If an account exists, a reset link has been sent."
                    } else {
                        self.infoMessage = nsError.localizedDescription
                    }
                } else {
                    self.infoMessage = "If an account exists, a reset link has been sent to your email."

                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                        self.dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    ForgotPasswordView()
}
