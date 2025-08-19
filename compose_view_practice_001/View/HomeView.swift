import SwiftUI
struct CardModel: Identifiable {
    var id = UUID()
    var name: String
    var icon: String
}

struct HomeView: View {
    var card: [CardModel] = [
        CardModel(name: "Booking ticket", icon: "ticket"),
        CardModel(name: "Tracking package", icon: "Tracking")
    ]
    var images: [String] = ["slice1", "slice2", "slice3", "slice4"]
    @State private var currentIndex: Int = 0
    let timer = Timer.publish(every: 3, on: .main, in: .common).autoconnect()
    
    
    var body: some View {
        NavigationStack{
            VStack(spacing: 90) {
                TabView(selection: $currentIndex) {
                    ForEach(images.indices , id: \.self){ index in
                        Image(images[index])
                            .resizable()
                            .scaledToFit()
                            .frame(maxWidth: .infinity)
                    }
                }
                .tabViewStyle(.page)
                .indexViewStyle(.page(backgroundDisplayMode: .never))
                .onReceive(timer){ _ in
                    withAnimation{
                        currentIndex = (currentIndex + 1) %
                        images.count
                    }
                    
                }
                VStack(alignment: .center, spacing: 32){
                    Text("Our Service")
                        .font(.system(size: 20, weight: .semibold, design: .default))
                        .frame(maxWidth: .infinity, alignment: .leading)
                    HStack(spacing: 60){
                        ForEach(card) { item in
                            serviceCard(txt: item.name, icon: item.icon)
                        }
                    }
                }
                .padding()
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack {
                        Text("Home")
                            .font(.headline)
                            .foregroundStyle(.white)
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.green, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
        
    }
}

#Preview {
    HomeView()
}

func serviceCard(txt: String, icon: String) -> some View{
    VStack(spacing: 32){
        Text(txt)
        Image(icon)
            .resizable()
            .scaledToFit()
            .frame(maxWidth: 120)
    }
}
