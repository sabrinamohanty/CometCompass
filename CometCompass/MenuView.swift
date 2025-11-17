import SwiftUI

struct MenuView: View {

    @Environment(\.dismiss) var dismiss

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {

                HStack {
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark")
                            .font(.title2)
                            .foregroundColor(.black)
                            .padding()
                    }

                    Spacer()

                    Text("Menu")
                        .font(.headline)

                    Spacer()

                    Image(systemName: "person.circle")
                        .font(.title2)
                        .padding()
                }
                .background(Color.orange)

                List {
                    Section(header: Text("Your account")) {
                        NavigationLink("Accounts Center") {}
                        NavigationLink("Settings") {}
                    }

                    Section(header: Text("Resources")) {
                        NavigationLink("Events & Calendar") {}
                        NavigationLink("Clubs & Organizations") {}
                        NavigationLink("Campus Services") {}
                        NavigationLink("Feedback / Report Issue") {}
                        NavigationLink("About / Help") {}
                    }

                    Section {
                        Text("Add Account")
                            .foregroundColor(.blue)
                        Text("Logout")
                            .foregroundColor(.red)
                    }
                }
            }
        }
    }
}
