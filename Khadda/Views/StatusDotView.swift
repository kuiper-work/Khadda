//
//  StatusDotView.swift
//  Khadda
//
//  Created by Jay Desai on 11/26/26.
//

import SwiftUI

// MARK: - StatusDotView
/// A reusable status indicator dot component.
/// Displays a green dot with a pulsating aura when active (`isActive == true`)
/// or a solid grey dot when standby/inactive (`isActive == false`).
struct StatusDotView: View {
    /// Controls whether the indicator represents an active state (green/pulsating) or inactive state (grey).
    var isActive: Bool
    
    /// State variable animating the expanding aura ring scale and opacity.
    @State private var isPulsating = false

    var body: some View {
        ZStack {
            // Expanding aura ring (rendered only when active)
            if isActive {
                Circle()
                    .fill(Color.green.opacity(0.35))
                    .frame(width: 18, height: 18)
                    .scaleEffect(isPulsating ? 1.6 : 0.8)
                    .opacity(isPulsating ? 0.0 : 0.9)
            }
            
            // Core solid dot indicator
            Circle()
                .fill(isActive ? Color.green : Color.gray)
                .frame(width: 8, height: 8)
        }
        .onAppear {
            if isActive {
                startPulsatingAnimation()
            }
        }
        .onChange(of: isActive) { _, newValue in
            if newValue {
                startPulsatingAnimation()
            } else {
                isPulsating = false
            }
        }
    }
    
    /// Starts the continuous smooth pulse animation loop for the outer aura ring.
    private func startPulsatingAnimation() {
        withAnimation(.easeOut(duration: 1.2).repeatForever(autoreverses: false)) {
            isPulsating = true
        }
    }
}

#Preview {
    StatusDotView(isActive: true)
}
