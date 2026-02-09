import SwiftUI

struct SummaryHeader: View {
    @Binding var selectedMonth: Int
    @Binding var selectedYear: Int
    let totalIncome: Double
    let totalExpenses: Double
    let margin: Double
    
    let months = ["Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio", "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"]
    let years = Array(2020...2030)
    
    var body: some View {
        VStack(spacing: 20) {
            // Fila 1: Selectores a la izquierda y Semáforo a la derecha
            HStack {
                HStack(spacing: 8) {
                    Menu {
                        Picker("Mes", selection: $selectedMonth) {
                            ForEach(0..<12) { index in
                                Text(months[index]).tag(index + 1)
                            }
                        }
                    } label: {
                        HStack(spacing: 4) {
                            Text(months[selectedMonth - 1])
                            Image(systemName: "chevron.down")
                                .font(.system(size: 10, weight: .bold))
                        }
                        .font(.system(.subheadline, design: .rounded))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.black.opacity(0.05))
                        .clipShape(Capsule())
                    }
                    
                    Menu {
                        Picker("Año", selection: $selectedYear) {
                            ForEach(years, id: \.self) { year in
                                Text(String(year)).tag(year)
                            }
                        }
                    } label: {
                        HStack(spacing: 4) {
                            Text(String(selectedYear))
                            Image(systemName: "chevron.down")
                                .font(.system(size: 10, weight: .bold))
                        }
                        .font(.system(.subheadline, design: .rounded))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.black.opacity(0.05))
                        .clipShape(Capsule())
                    }
                }
                .foregroundColor(.primary)
                
                Spacer()
                
                // Semáforo
                Circle()
                    .fill(statusColor)
                    .frame(width: 14, height: 14)
                    .overlay(Circle().stroke(Color.white.opacity(0.5), lineWidth: 2))
                    .shadow(color: statusColor.opacity(0.4), radius: 4)
            }
            .padding(.horizontal, 4)
            
            // Cuerpo del Resumen: Margen a la izquierda, Totales a la derecha
            HStack(alignment: .center) {
                // Margen (Grande a la izquierda) - SIEMPRE NEGRO
                Text(String(format: "%.0f", margin))
                    .font(.system(size: 48, weight: .bold, design: .rounded))
                    .foregroundColor(.black)
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
                
                Spacer()
                
                // Totales (Dos líneas a la derecha)
                VStack(alignment: .trailing, spacing: 4) {
                    Text(String(format: "%.0f", totalIncome))
                        .font(.system(.title3, design: .rounded))
                        .fontWeight(.bold)
                        .foregroundColor(.green)
                    
                    Text(String(format: "%.0f", totalExpenses))
                        .font(.system(.title3, design: .rounded))
                        .fontWeight(.bold)
                        .foregroundColor(.red)
                }
            }
            .padding(.horizontal, 4)
        }
        .padding(24)
        // Aplicando el nuevo efecto Liquid Glass oficial
        .glassEffect(.regular.tint(.white.opacity(0.1)).interactive(), in: .rect(cornerRadius: 35))
        .shadow(color: Color.black.opacity(0.05), radius: 20, x: 0, y: 10)
        .padding(.horizontal)
        .padding(.top, 10)
    }
    
    private var statusColor: Color {
        // Rojo <= 0, Verde > 0
        if margin > 0 {
            return .green
        } else {
            return .red
        }
    }
}

#Preview {
    SummaryHeader(selectedMonth: .constant(2), selectedYear: .constant(2026), totalIncome: 1000, totalExpenses: 500, margin: 500)
}
