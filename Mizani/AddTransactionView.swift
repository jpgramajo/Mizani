import SwiftUI
import SwiftData

struct AddTransactionView: View {
    @Environment(\.modelContext) var modelContext
    
    @State private var details: String = ""
    @State private var amount: String = ""
    @State private var category: String = "Gasto"
    @State private var isRecurring: Bool = false
    @State private var timestamp: Date = Date()
    
    let categories = ["Ingreso", "Ahorro", "Gasto"]
    
    var body: some View {
        ZStack {
            // Fondo coherente
            LinearGradient(colors: [Color.white, Color(red: 0.95, green: 0.95, blue: 1.0)], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            ScrollView {
                VStack {
                    Text("Nueva Transacción")
                        .font(.system(.largeTitle, design: .rounded))
                        .fontWeight(.bold)
                        .padding(.top, 40)
                        .padding(.bottom, 20)
                    
                    VStack(spacing: 25) {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Detalles")
                                .font(.system(.caption, design: .rounded))
                                .fontWeight(.bold)
                                .foregroundColor(.secondary)
                            
                            TextField("Descripción", text: $details)
                                .padding()
                                .background(Color.black.opacity(0.05))
                                .clipShape(RoundedRectangle(cornerRadius: 15))
                            
                            TextField("Monto", text: $amount)
                                .keyboardType(.decimalPad)
                                .padding()
                                .background(Color.black.opacity(0.05))
                                .clipShape(RoundedRectangle(cornerRadius: 15))
                        }
                        
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Categoría")
                                .font(.system(.caption, design: .rounded))
                                .fontWeight(.bold)
                                .foregroundColor(.secondary)
                            
                            Picker("Categoría", selection: $category) {
                                ForEach(categories, id: \.self) { cat in
                                    Text(cat).tag(cat)
                                }
                            }
                            .pickerStyle(.segmented)
                        }
                        
                        VStack(spacing: 15) {
                            Toggle(isOn: $isRecurring) {
                                HStack {
                                    Image(systemName: "calendar.badge.clock")
                                        .foregroundColor(.blue)
                                    Text("Recurrente (Mensual)")
                                        .font(.system(.body, design: .rounded))
                                        .fontWeight(.medium)
                                }
                            }
                            .toggleStyle(SwitchToggleStyle(tint: .blue))
                            
                            DatePicker("Fecha", selection: $timestamp, displayedComponents: .date)
                                .font(.system(.body, design: .rounded))
                        }
                        .padding()
                        .background(Color.black.opacity(0.05))
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                        
                        Button(action: saveTransaction) {
                            HStack {
                                Image(systemName: "checkmark.circle.fill")
                                Text("Guardar Transacción")
                            }
                            .font(.system(.headline, design: .rounded))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(LinearGradient(colors: [.blue, .blue.opacity(0.8)], startPoint: .top, endPoint: .bottom))
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                            .shadow(color: .blue.opacity(0.3), radius: 10, x: 0, y: 5)
                        }
                        .disabled(details.isEmpty || amount.isEmpty)
                        .padding(.top, 10)
                    }
                    .padding(24)
                    .glassEffect(.regular.tint(.white.opacity(0.1)).interactive(), in: .rect(cornerRadius: 35))
                    .padding(.horizontal)
                    .padding(.bottom, 140)
                }
            }
        }
    }
    
    private func saveTransaction() {
        if let amountValue = Double(amount) {
            let newTransaction = Transaction(
                timestamp: timestamp,
                details: details,
                amount: amountValue,
                category: category,
                isRecurring: isRecurring
            )
            modelContext.insert(newTransaction)
            
            // Reset fields
            details = ""
            amount = ""
            category = "Gasto"
            isRecurring = false
            timestamp = Date()
            
            // Feedback
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)
        }
    }
}

#Preview {
    AddTransactionView()
}
