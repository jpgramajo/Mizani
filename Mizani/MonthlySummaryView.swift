import SwiftUI
import SwiftData

struct MonthlySummaryView: View {
    @Query private var transactions: [Transaction]
    
    var body: some View {
        ZStack {
            // Fondo coherente
            LinearGradient(colors: [Color.white, Color(red: 0.95, green: 0.95, blue: 1.0)], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            VStack {
                Text("Resumen Mensual")
                    .font(.system(.largeTitle, design: .rounded))
                    .fontWeight(.bold)
                    .padding(.top, 40)
                    .padding(.bottom, 20)
                
                ScrollView {
                    VStack(spacing: 16) {
                        ForEach(groupedMonthlyData, id: \.month) { data in
                            MonthlySummaryRow(data: data)
                        }
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 140)
                }
            }
        }
    }
    
    private var groupedMonthlyData: [MonthlyData] {
        let calendar = Calendar.current
        let grouped = Dictionary(grouping: transactions) { transaction in
            calendar.dateComponents([.year, .month], from: transaction.timestamp)
        }
        
        return grouped.map { (components, trans) in
            let income = trans.filter { $0.category == "Ingreso" }.reduce(0) { $0 + $1.amount }
            let expenses = trans.filter { $0.category == "Gasto" }.reduce(0) { $0 + $1.amount }
            let savings = trans.filter { $0.category == "Ahorro" }.reduce(0) { $0 + $1.amount }
            
            let monthName = calendar.monthSymbols[(components.month ?? 1) - 1]
            let year = components.year ?? 2026
            
            return MonthlyData(month: "\(monthName) \(year)", income: income, expenses: expenses, savings: savings, date: calendar.date(from: components) ?? Date())
        }.sorted { $0.date > $1.date }
    }
}

struct MonthlyData {
    let month: String
    let income: Double
    let expenses: Double
    let savings: Double
    let date: Date
}

struct MonthlySummaryRow: View {
    let data: MonthlyData
    
    var body: some View {
        VStack(spacing: 12) {
            Text(data.month)
                .font(.system(.headline, design: .rounded))
                .foregroundColor(.black)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            HStack(spacing: 20) {
                SummaryStat(label: "Ingresos", amount: data.income, color: .green)
                SummaryStat(label: "Gastos", amount: data.expenses, color: .red)
                SummaryStat(label: "Ahorro", amount: data.savings, color: .blue)
            }
        }
        .padding(20)
        .glassEffect(.regular.tint(.white.opacity(0.1)).interactive(), in: .rect(cornerRadius: 25))
    }
}

struct SummaryStat: View {
    let label: String
    let amount: Double
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.system(.caption, design: .rounded))
                .foregroundColor(.secondary)
            Text(String(format: "%.0f", amount))
                .font(.system(.subheadline, design: .rounded))
                .fontWeight(.bold)
                .foregroundColor(color)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    MonthlySummaryView()
        .modelContainer(for: Transaction.self, inMemory: true)
}
