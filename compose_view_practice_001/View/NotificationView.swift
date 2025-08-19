
import SwiftUI

struct NotificationView: View {
    @State var isShow: Bool = false
    var body: some View {
        NavigationStack{
            ScrollView{
                Button{
                    isShow = true
                } label: {
                    VStack{
                        HStack(spacing: 16){
                            Image(systemName: "bell")
                            VStack(alignment: .leading, spacing: 12){
                                Text("បញ្ចុះតម្លៃ 15% គ្រប់ទិសដៅធ្វើដំណើរ")
                                Text("ក្រុមហ៊ុនខេមបូលីង២១ បញ្ចុះតម្លៃ 15% រាល់អតិថិជនកក់សំបុត្រតាម")
                                    .lineLimit(1)
                                    .truncationMode(.tail)
                            }
                        }
                        .padding()
                        .foregroundStyle(.black.opacity(0.8))
                        Divider()
                        Spacer()
                    }
                    .sheet(isPresented: $isShow){
                        notificationModal()
                            .presentationDetents([.medium])
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack {
                        Text("Notification")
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
    NotificationView()
}


func notificationModal() -> some View{
    VStack(alignment: .leading, spacing: 0){
        Group{
            Text("មានបញ្ចុះតម្លៃ 15% គ្រប់ទិសដៅធ្វើដំណើរ...!")
                .lineLimit(1).truncationMode(.tail)
                .bold()
                .font(.title3)
            Text("ក្រុមហ៊ុនខេមបូលីង២១ បញ្ចុះតម្លៃ 15% រាល់អតិថិជនតាមរយៈ App ដោយគ្រាន់តែប្រើ coupon code: cambolink21 Hotline: 017/086/067/83 83 51")
                .multilineTextAlignment(.leading)
                .font(.body)
                .opacity(0.8)
            Image("slice2")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity)
        }
        .padding()
        .foregroundStyle(.black)
    }
}
