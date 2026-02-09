import SwiftUI

struct TransactionRow: View {
    let transaction: Transaction
    
    var body: some View {
        HStack(spacing: 15) {
            Text("\(Calendar.current.component(.day, from: transaction.timestamp))")
                .font(.system(.headline, design: .rounded))
                .foregroundColor(.secondary)
                .frame(width: 30, alignment: .leading)
            
            Text(transaction.details)
                .font(.system(.body, design: .rounded))
                .foregroundColor(.primary)
                .lineLimit(1)
                .truncationMode(.tail)
            
            Spacer()
            
            Text("\(transaction.category == "Ingreso" ? "+" : "-")\(String(format: "%.0f", transaction.amount))")
                .font(.system(.headline, design: .rounded))
                .foregroundColor(transaction.category == "Ingreso" ? .green : .red)
                .bold()
        }
        .padding(16)
        // Aplicando el nuevo efecto Liquid Glass oficial
        .glassEffect(.regular.tint(.white.opacity(0.05)).interactive(), in: .rect(cornerRadius: 22))
        .padding(.horizontal)
        .padding(.vertical, 4)
    }
}
