import SwiftUI

struct TechHelpView: View {

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {

            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "chevron.left")
                        .font(.title2)
                        .foregroundColor(.black)
                }

                Spacer()

                Text("Tech Help")
                    .font(.headline)
                    .foregroundColor(.black)

                Spacer()

                Image(systemName: "person.crop.circle")
                    .font(.title2)
                    .foregroundColor(.black)
            }
            .padding()
            .background(Color.orange)

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {

                    HStack {
                        Image(systemName: "magnifyingglass")
                        Text("Search tech support resources")
                            .foregroundColor(.gray)
                        Spacer()
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)

                    Text("Featured Resources")
                        .font(.headline)

                    VStack(spacing: 0) {
                        resourceRow(title: "Getting Started with Wi-Fi", icon: "wifi")
                    }
                    .background(Color.white)
                    .cornerRadius(10)
                    .shadow(radius: 1)

                    Text("Resources")
                        .font(.headline)

                    VStack(spacing: 0) {
                        resourceRow(title: "UTD Help Desk", icon: "phone")
                        Divider()
                        resourceRow(title: "Wi-Fi & Networking", icon: "wifi")
                        Divider()
                        resourceRow(title: "Software Downloads", icon: "square.and.arrow.down")
                        Divider()
                        resourceRow(title: "Password & Duo Help", icon: "key")
                        Divider()
                        resourceRow(title: "Computer Labs", icon: "desktopcomputer")
                    }
                    .background(Color.white)
                    .cornerRadius(10)
                    .shadow(radius: 1)
                }
                .padding()
            }
            .background(Color.orange.opacity(0.05))
        }
        .ignoresSafeArea(edges: .bottom)
    }

    private func resourceRow(title: String, icon: String) -> some View {
        HStack {
            Image(systemName: icon)
            Text(title)
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
    }
}

#Preview {
    TechHelpView()
}
