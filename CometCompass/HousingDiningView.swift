import SwiftUI

struct HousingDiningView: View {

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

                Text("Housing & Dining")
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
                        Text("Search housing & dining resources")
                            .foregroundColor(.gray)
                        Spacer()
                    }
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(10)

                    Text("Featured Resources")
                        .font(.headline)

                    VStack(spacing: 0) {
                        resourceRow(title: "Campus Dining Guide", icon: "fork.knife")
                    }
                    .background(Color.white)
                    .cornerRadius(10)
                    .shadow(radius: 1)

                    Text("Resources")
                        .font(.headline)

                    VStack(spacing: 0) {
                        resourceRow(title: "Residence Halls", icon: "house.fill")
                        Divider()
                        resourceRow(title: "Off-Campus Housing", icon: "building.2")
                        Divider()
                        resourceRow(title: "Meal Plans", icon: "creditcard")
                        Divider()
                        resourceRow(title: "Dining Hall Hours", icon: "clock")
                        Divider()
                        resourceRow(title: "Food Allergy Support", icon: "heart")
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
    HousingDiningView()
}
