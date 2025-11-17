import SwiftUI

struct AcademicsView: View {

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

                Text("Academics")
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
                        Text("Search academic resources")
                            .foregroundColor(.gray)
                        Spacer()
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)

                    Text("Featured Resources")
                        .font(.headline)

                    VStack(spacing: 0) {
                        resourceRow(title: "How to use eLearning",
                                    icon: "doc.text")
                    }
                    .background(Color.white)
                    .cornerRadius(10)
                    .shadow(radius: 1)

                    Text("Resources")
                        .font(.headline)

                    VStack(spacing: 0) {
                        resourceRow(title: "Peer Led Team Learning", icon: "person.3")
                        Divider()
                        resourceRow(title: "McDermott Library", icon: "building.columns")
                        Divider()
                        resourceRow(title: "eLearning Platform", icon: "desktopcomputer")
                        Divider()
                        resourceRow(title: "Writing Center", icon: "pencil")
                        Divider()
                        resourceRow(title: "Math Help", icon: "plus.slash.minus")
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
    AcademicsView()
}
