import SwiftUI

struct CampusLifeView: View {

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

                Text("Campus Life")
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
                        Text("Search campus life resources")
                            .foregroundColor(.gray)
                        Spacer()
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)

                    Text("Featured Resources")
                        .font(.headline)

                    VStack(spacing: 0) {
                        resourceRow(title: "Welcome Week Events", icon: "calendar")
                    }
                    .background(Color.white)
                    .cornerRadius(10)
                    .shadow(radius: 1)

                    Text("Resources")
                        .font(.headline)

                    VStack(spacing: 0) {
                        resourceRow(title: "Student Union", icon: "building.columns")
                        Divider()
                        resourceRow(title: "Recreation Center", icon: "figure.walk")
                        Divider()
                        resourceRow(title: "Student Organizations", icon: "person.3")
                        Divider()
                        resourceRow(title: "Campus Events", icon: "sparkles")
                        Divider()
                        resourceRow(title: "Volunteer Opportunities", icon: "hands.sparkles")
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
    CampusLifeView()
}
