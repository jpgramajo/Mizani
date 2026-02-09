import SwiftUI
#if os(iOS)
import UIKit
#endif

struct LiquidMenuBar: View {
    @Binding var selectedTab: Int
    @Namespace private var glassNamespace
    
    let icons = ["house.fill", "chart.pie.fill", "plus.circle.fill"]
    let labels = ["Inicio", "Resumen", "Nueva"]
    
    var body: some View {
        GlassEffectContainer {
            HStack(spacing: 0) {
                ForEach(0..<3, id: \.self) { index in
                    TabButton(
                        index: index,
                        selectedTab: $selectedTab,
                        icon: icons[index],
                        label: labels[index],
                        namespace: glassNamespace
                    )
                }
            }
            .padding(.horizontal, 30)
        }
        .background(
            Capsule()
                .fill(Color.white.opacity(0.9))
                .frame(height: 70)
                .shadow(color: .black.opacity(0.1), radius: 5, y: 2)
        )
        .padding(.horizontal, 24)
        .padding(.bottom, 20)
    }
}

struct TabButton: View {
    let index: Int
    @Binding var selectedTab: Int
    let icon: String
    let label: String
    let namespace: Namespace.ID
    
    var body: some View {
        ZStack {
            // 1. La "Burbuja" de selección (Nivel Base)
                if selectedTab == index {
                    Capsule()
                        .fill(Color.white.opacity(0.2))
                        .frame(width: 80, height: 48)
                        .matchedGeometryEffect(id: "bubble", in: namespace)
                        .overlay(
                            Capsule()
                                .stroke(bubbleColor(for: index), lineWidth: 2)
                        )
                        .shadow(color: bubbleColor(for: index).opacity(0.4), radius: 8)
                .zIndex(-1)
                }
                
                // 2. El Icono y Etiqueta (Nivel Superior)
            VStack(spacing: 2) {
                Image(systemName: icon)
                    .font(.system(size: 22, weight: .bold))
                Text(label)
                    .font(.system(size: 10, weight: .heavy, design: .rounded))
            }
            // Usamos colores sólidos y mayor peso para evitar que el cristal los opaque
            .foregroundStyle(selectedTab == index ? .black : .black.opacity(0.7))
            .zIndex(10) // Forzar que esté sobre la burbuja
            .contentShape(Rectangle())
            .onTapGesture {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.6, blendDuration: 0.2)) {
                    selectedTab = index
                }
                // Haptic Feedback
#if os(iOS)
                    let generator = UISelectionFeedbackGenerator()
                    generator.selectionChanged()
#endif
                }
            }
            .frame(maxWidth: .infinity)
    }
    
    private func bubbleColor(for index: Int) -> Color {
        switch index {
        case 0: return .blue
        case 1: return .green
        case 2: return .orange
        default: return .white
        }
    }
}

#Preview {
    ZStack {
        Color.blue.opacity(0.1).ignoresSafeArea()
        VStack {
            Spacer()
            LiquidMenuBar(selectedTab: .constant(0))
        }
    }
}
