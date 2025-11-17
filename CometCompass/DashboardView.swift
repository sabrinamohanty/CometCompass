import SwiftUI

struct DashboardView: View {

    @State private var showMenu = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {

                HStack {
                    Button(action: {
                        showMenu = true
                    }) {
                        Image(systemName: "line.3.horizontal")
                            .font(.title2)
                            .padding(8)
                            .background(Color.orange.opacity(0.9))
                            .cornerRadius(6)
                            .foregroundColor(.black)
                    }

                    Spacer()

                    Text("Comet Compass")
                        .font(.headline)
                        .foregroundColor(.black)

                    Spacer()

                    Image(systemName: "person.crop.circle")
                        .font(.title2)
                        .foregroundColor(.black)
                        .padding(8)
                }
                .padding(.vertical, 8)
                .padding(.horizontal)
                .background(Color.orange)

                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {

                        Text("Hello! Welcome Back Comet!")
                            .font(.title3)
                            .fontWeight(.semibold)
                            .padding(.top, 12)

                        Text("Quick Actions")
                            .font(.headline)

                        VStack(spacing: 12) {
                            HStack(spacing: 12) {
                                quickActionButton(title: "AI Chatbox",
                                                  systemImage: "bubble.left.and.bubble.right.fill")
                                quickActionButton(title: "Orbit Planner",
                                                  systemImage: "calendar")
                            }
                            HStack(spacing: 12) {
                                NavigationLink {
                                    CompassLibraryView()
                                } label: {
                                    HStack {
                                        Image(systemName: "building.columns")
                                        Text("Compass Library")
                                            .font(.subheadline)
                                            .fontWeight(.semibold)
                                    }
                                    .frame(maxWidth: .infinity, minHeight: 60)
                                    .background(Color.orange)
                                    .foregroundColor(.black)
                                    .cornerRadius(6)
                                }

                                quickActionButton(title: "Recommendations",
                                                  systemImage: "bookmark.fill")
                            }
                        }

                        VStack {
                            Rectangle()
                                .fill(Color.gray.opacity(0.2))
                                .frame(height: 180)
                                .overlay(
                                    Text("Campus map goes here")
                                        .foregroundColor(.gray)
                                )
                                .cornerRadius(8)

                            Text("View full map")
                                .font(.footnote)
                                .foregroundColor(.blue)
                                .frame(maxWidth: .infinity, alignment: .trailing)
                                .padding(.top, 4)
                        }

                        VStack(alignment: .leading, spacing: 8) {
                            Text("Notifications")
                                .font(.headline)

                            VStack(alignment: .leading, spacing: 6) {
                                Text("CS 1436")
                                    .fontWeight(.semibold)
                                Text("Club meeting tomorrow (10/14) at 5pm")
                                    .font(.footnote)

                                Divider()

                                Text("UT Dallas")
                                    .fontWeight(.semibold)
                                Text("Dining Hall new hours")
                                    .font(.footnote)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)
                            .shadow(color: Color.black.opacity(0.05),
                                    radius: 4, x: 0, y: 2)
                        }

                        Spacer(minLength: 40)
                    }
                    .padding(.horizontal)
                }

                Divider()
                HStack {
                    navItem(systemImage: "house.fill", label: "Home", isSelected: true)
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
            .sheet(isPresented: $showMenu) {
                MenuView()
            }
        }
    }


    private func quickActionButton(title: String,
                                   systemImage: String) -> some View {
        Button(action: {
        }) {
            HStack {
                Image(systemName: systemImage)
                Text(title)
                    .font(.subheadline)
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity, minHeight: 60)
            .background(Color.orange)
            .foregroundColor(.black)
            .cornerRadius(6)
        }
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
    DashboardView()
}
