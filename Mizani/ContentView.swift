//
//  ContentView.swift
//  Mizani
//
//  Created by Juan Pablo Gramajo on 8/02/26.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        ZStack {
            // Capa de Contenido
            Group {
                if selectedTab == 0 {
                    HomeView()
                } else if selectedTab == 1 {
                    MonthlySummaryView()
                } else {
                    AddTransactionView()
                }
            }
            .transition(.opacity)
            
            // Barra de Navegación Líquida
            VStack {
                Spacer()
                LiquidMenuBar(selectedTab: $selectedTab)
            }
            .ignoresSafeArea(.keyboard)
        }
        .preferredColorScheme(.light)
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Transaction.self, inMemory: true)
}
