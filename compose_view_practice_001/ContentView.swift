import SwiftUI
struct ContentView: View {
    let tabs: [TabModel] = [
        TabModel(icon: "house", title: "Home", view: AnyView(HomeView())),
        TabModel(icon: "ticket", title: "Ticket", view: AnyView(TicketView())),
        TabModel(icon: "bell", title: "Notifications", view: AnyView(NotificationView()))
    ]
    
    var body: some View {
        TabView {
            ForEach(tabs) { tab in
                tab.view
                    .tabItem {
                        Image(systemName: tab.icon)
                        Text(tab.title)
                    }
            }
        }
        .accentColor(.green)
    }
}
#Preview {
    ContentView()
}
