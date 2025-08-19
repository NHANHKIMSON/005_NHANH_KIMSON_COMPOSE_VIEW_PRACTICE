//
//  TicketView.swift
//  compose_view_practice_001
//
//  Created by Apple on 8/19/25.
//

import SwiftUI
import Foundation



struct TicketView: View {
    
    var body: some View {
        NavigationStack{
            VStack{
                Image("Notfound")
                    .resizable()
                    .scaledToFit()
                Text("You don't have any booking yet!")
                    .font(.title3)
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    HStack {
                        Text("Ticket")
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
    TicketView()
}
