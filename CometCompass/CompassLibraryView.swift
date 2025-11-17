import SwiftUI

struct CompassLibraryView: View {

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {

            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: "xmark")
                        .font(.title2)
                        .foregroundColor(.black)
                        .padding(.leading, 8)
                }

                Spacer()

                Text("Compass Library")
                    .font(.headline)
                    .foregroundColor(.black)

                Spacer()

                Image(systemName: "person.crop.circle")
                    .font(.title2)
                    .foregroundColor(.black)
                    .padding(.trailing, 8)
            }
            .padding(.vertical, 8)
            .padding(.horizontal)
            .background(Color.orange)

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {

                    HStack {
                        Image(systemName: "magnifyingglass")
                        Text("Search resources, tutorials, etc")
                            .foregroundColor(.gray)
                            .font(.subheadline)
                        Spacer()
                    }
                    .padding(10)
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)

                    Text("Featured Resources")
                        .font(.headline)
                        .padding(.top, 4)

                    VStack(spacing: 0) {
                        featuredRow(title: "How to use eLearning",
                                    systemImage: "doc.text")
                        Divider()
                        featuredRow(title: "Campus Dining Guide",
                                    systemImage: "fork.knife")
                    }
                    .background(Color.white)
                    .cornerRadius(10)
                    .shadow(color: Color.black.opacity(0.05),
                            radius: 4, x: 0, y: 2)

                    Text("Categories")
                        .font(.headline)
                        .padding(.top, 4)

                    VStack(spacing: 16) {

                        HStack(spacing: 16) {
                            NavigationLink(
                                destination: AcademicsView()
                            ) {
                                categoryCard("Academics")
                            }

                            NavigationLink(
                                destination: HousingDiningView()
                            ) {
                                categoryCard("Housing & Dining")
                            }
                        }

                        HStack(spacing: 16) {
                            NavigationLink(
                                destination: CampusLifeView()
                            ) {
                                categoryCard("Campus Life")
                            }

                            NavigationLink(
                                destination: TechHelpView()
                            ) {
                                categoryCard("Tech Help")
                            }
                        }

                        HStack(spacing: 16) {
                            NavigationLink(
                                destination: CareerView()
                            ) {
                                categoryCard("Career")
                            }

                            NavigationLink(
                                destination: WellnessSupportView()
                            ) {
                                categoryCard("Wellness & Support")
                            }
                        }
                    }
                    .padding(.top, 4)

                    Spacer(minLength: 40)
                }
                .padding()
            }
            .background(Color.orange.opacity(0.06))

            Divider()
            HStack {
                navItem(systemImage: "house.fill", label: "Home")
                Spacer()
                navItem(systemImage: "magnifyingglass", label: "Search")
                Spacer()
                navItem(systemImage: "person.2.fill", label: "Connections")
                Spacer()
                navItem(systemImage: "bell.fill", label: "Alerts")
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 10)
            .background(Color.orange.opacity(0.9))
        }
        .ignoresSafeArea(edges: .bottom)
    }

    private func featuredRow(title: String,
                             systemImage: String) -> some View {
        HStack {
            Image(systemName: systemImage)
            Text(title)
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
    }

    private func categoryCard(_ title: String) -> some View {
        Text(title)
            .font(.subheadline)
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity, minHeight: 60)
            .background(Color.orange)
            .foregroundColor(.black)
            .cornerRadius(6)
    }

    private func navItem(systemImage: String,
                         label: String,
                         isSelected: Bool = false) -> some View {
        VStack(spacing: 4) {
            Image(systemName: systemImage)
            Text(label)
                .font(.caption2)
        }
        .foregroundColor(isSelected ? .black : .black.opacity(0.7))
    }
}

#Preview {
    NavigationStack {
        CompassLibraryView()
    }
}
