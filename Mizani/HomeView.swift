import SwiftUI
import SwiftData

struct HomeView: View {
    @Query(sort: \Transaction.timestamp, order: .reverse) private var transactions: [Transaction]
    
    @State private var selectedMonth: Int = Calendar.current.component(.month, from: Date())
    @State private var selectedYear: Int = Calendar.current.component(.year, from: Date())
    
    var filteredTransactions: [Transaction] {
        transactions.filter { transaction in
            let components = Calendar.current.dateComponents([.month, .year], from: transaction.timestamp)
            return components.month == selectedMonth && components.year == selectedYear
        }
    }
    
    var totalIncome: Double {
        filteredTransactions.filter { $0.category == "Ingreso" }.reduce(0) { $0 + $1.amount }
    }
    
    var totalExpenses: Double {
        filteredTransactions.filter { $0.category == "Gasto" }.reduce(0) { $0 + $1.amount }
    }
    
    var totalAhorro: Double {
        filteredTransactions.filter { $0.category == "Ahorro" }.reduce(0) { $0 + $1.amount }
    }
    
    var margin: Double {
        totalIncome - totalExpenses - totalAhorro
    }
    
    var body: some View {
        ZStack {
            // Fondo Liquid (Light)
            LinearGradient(colors: [Color.white, Color(red: 0.95, green: 0.95, blue: 1.0)], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            // Círculos flotantes sutiles
            GeometryReader { geometry in
                ZStack {
                    Circle()
                        .fill(Color.blue.opacity(0.05))
                        .frame(width: 400, height: 400)
                        .blur(radius: 60)
                        .offset(x: -100, y: 150)
                    
                    Circle()
                        .fill(Color.purple.opacity(0.05))
                        .frame(width: 300, height: 300)
                        .blur(radius: 50)
                        .offset(x: geometry.size.width - 150, y: -50)
                    
                    Circle()
                        .fill(Color.pink.opacity(0.03))
                        .frame(width: 250, height: 250)
                        .blur(radius: 40)
                        .offset(x: 50, y: 400)
                }
            }
            
            VStack(spacing: 8) {
                SummaryHeader(
                    selectedMonth: $selectedMonth,
                    selectedYear: $selectedYear,
                    totalIncome: totalIncome,
                    totalExpenses: totalExpenses,
                    margin: margin
                )
                
                ScrollView {
                    LazyVStack(spacing: 6) {
                        ForEach(filteredTransactions) { transaction in
                            TransactionRow(transaction: transaction)
                        }
                    }
                    .padding(.top, 4)
                    .padding(.bottom, 140)
                }
            }
        }
    }
}

#Preview {
    HomeView()
        .modelContainer(for: Transaction.self, inMemory: true)
}
