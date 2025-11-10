//
//  LaunchScreen.swift
//  PhotoBooth
//
//  Created by Humeyra Gümüş on 9.11.2025.
//

import SwiftUI

struct LaunchScreen: View {
    @State private var isActive = false
    @State private var logoScale: CGFloat = 0.5
    @State private var logoOpacity: Double = 0
    @State private var sparkleOffset: CGFloat = -100
    
    var body: some View {
        ZStack {
            if isActive {
                ContentView()
            } else {
                // Launch screen
                ZStack {
                    // Pembe simli perde arka plan
                    Image("pink_curtain")
                        .resizable()
                        .scaledToFill()
                        .ignoresSafeArea()
                        .overlay(
                            Color.black.opacity(0.3)
                                .ignoresSafeArea()
                        )
                    
                    // Animasyonlu parıltılar
                    ForEach(0..<15, id: \.self) { index in
                        Circle()
                            .fill(Color.white.opacity(Double.random(in: 0.3...0.6)))
                            .frame(width: CGFloat.random(in: 10...25))
                            .position(
                                x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
                                y: sparkleOffset + CGFloat(index * 80)
                            )
                            .blur(radius: 4)
                    }
                    
                    VStack(spacing: 20) {
                        // Logo - Kamera Aperture
                        ZStack {
                            // Dış halka - gradient
                            Circle()
                                .stroke(
                                    LinearGradient(
                                        colors: [
                                            Color.white.opacity(0.8),
                                            Color.pink.opacity(0.6),
                                            Color.white.opacity(0.8)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ),
                                    lineWidth: 4
                                )
                                .frame(width: 140, height: 140)
                                .shadow(color: Color.pink.opacity(0.6), radius: 20, x: 0, y: 10)
                            
                            // İç daire
                            Circle()
                                .fill(Color.white.opacity(0.15))
                                .frame(width: 120, height: 120)
                                .overlay(
                                    Circle()
                                        .stroke(Color.white.opacity(0.3), lineWidth: 2)
                                )
                            
                            // Kamera aperture ikonu
                            Image(systemName: "camera.aperture")
                                .font(.system(size: 60, weight: .thin))
                                .foregroundColor(.white)
                                .shadow(color: Color.pink.opacity(0.8), radius: 15, x: 0, y: 5)
                        }
                        .scaleEffect(logoScale)
                        .opacity(logoOpacity)
                        
                        // App ismi
                        VStack(spacing: 8) {
                            Text("VINTAGE")
                                .font(.custom("Georgia", size: 32))
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .tracking(4)
                                .shadow(color: Color.pink.opacity(0.6), radius: 10, x: 0, y: 5)
                            
                            Text("PHOTOBOOTH")
                                .font(.custom("Georgia", size: 18))
                                .foregroundColor(.white.opacity(0.95))
                                .tracking(3)
                                .shadow(color: .black.opacity(0.4), radius: 8, x: 0, y: 4)
                        }
                        .opacity(logoOpacity)
                        
                        // Alt yazı
                        HStack(spacing: 6) {
                            Image(systemName: "sparkles")
                                .font(.system(size: 12))
                            Text("Create magical memories")
                                .font(.custom("Bradley Hand", size: 16))
                            Image(systemName: "sparkles")
                                .font(.system(size: 12))
                        }
                        .foregroundColor(.white.opacity(0.9))
                        .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 2)
                        .opacity(logoOpacity)
                        .padding(.top, 10)
                    }
                }
                .onAppear {
                    // Logo animasyonu
                    withAnimation(.easeOut(duration: 0.8)) {
                        logoScale = 1.0
                        logoOpacity = 1.0
                    }
                    
                    // Parıltı animasyonu
                    withAnimation(.linear(duration: 3).repeatForever(autoreverses: false)) {
                        sparkleOffset = UIScreen.main.bounds.height + 100
                    }
                    
                    // Ana ekrana geçiş
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        withAnimation(.easeInOut(duration: 0.5)) {
                            isActive = true
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    LaunchScreen()
}
