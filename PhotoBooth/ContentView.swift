import SwiftUI

struct ContentView: View {
    @State private var isAnimating = false
    @State private var showCamera = false
    @State private var sparkleOffset: CGFloat = 0
    
    var body: some View {
        ZStack {
            // Pembe simli perde arka plan
            Image("pink_curtain") // Arka plan görseli - Assets'e eklenecek
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .overlay(
                    Color.black.opacity(0.2)
                        .ignoresSafeArea()
                )
            
            // Animasyonlu parıltılar
            ForEach(0..<6, id: \.self) { index in
                Circle()
                    .fill(Color.white.opacity(0.3))
                    .frame(width: CGFloat.random(in: 8...20))
                    .position(
                        x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
                        y: sparkleOffset + CGFloat(index * 150)
                    )
                    .blur(radius: 3)
            }
            
            VStack(spacing: 0) {
                Spacer()
                    .frame(height: 40)
                
                // Logo Bölgesi
                VStack(spacing: 10) {
                    // Vintage çerçeve içinde logo
                    ZStack {
                        // Dekoratif çerçeve
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white.opacity(0.15))
                            .frame(width: 130, height: 130)
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.white.opacity(0.4), lineWidth: 2)
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 18)
                                    .stroke(Color.white.opacity(0.2), lineWidth: 1)
                                    .padding(5)
                            )
                            .shadow(color: Color.pink.opacity(0.3), radius: 15, x: 0, y: 8)
                        
                        // Kamera ikonu
                        VStack(spacing: 6) {
                            Image(systemName: "camera.aperture")
                                .font(.system(size: 38, weight: .thin))
                                .foregroundColor(.white)
                                .shadow(color: Color.pink.opacity(0.5), radius: 8, x: 0, y: 4)
                            
                            Text("VINTAGE")
                                .font(.custom("Georgia", size: 14))
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                                .tracking(1.5)
                            
                            Text("PHOTOBOOTH")
                                .font(.custom("Georgia", size: 9))
                                .foregroundColor(.white.opacity(0.9))
                                .tracking(1)
                        }
                    }
                    .scaleEffect(isAnimating ? 1.03 : 1.0)
                    .animation(.easeInOut(duration: 2.5).repeatForever(autoreverses: true), value: isAnimating)
                    
                    // Subtitle
                    Text("Create magical memories")
                        .font(.custom("Bradley Hand", size: 15))
                        .foregroundColor(.white.opacity(0.9))
                        .shadow(color: .black.opacity(0.3), radius: 4, x: 0, y: 2)
                }
                
                Spacer()
                    .frame(height: 30)
                
                // Özellikler kartları
                VStack(spacing: 10) {
                    FeatureCard(icon: "sparkles", text: "Vintage Filters")
                    FeatureCard(icon: "photo.stack", text: "3-Photo Strips")
                    FeatureCard(icon: "heart.text.square", text: "Add Notes")
                }
                .frame(maxWidth: 300)
                
                Spacer()
                
                // Start butonu
                Button(action: {
                    showCamera = true
                }) {
                    HStack(spacing: 10) {
                        Image(systemName: "camera.circle.fill")
                            .font(.system(size: 20))
                        Text("START SESSION")
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                            .tracking(0.3)
                    }
                    .foregroundColor(Color(red: 0.58, green: 0.44, blue: 0.32))
                    .padding(.horizontal, 30)
                    .frame(height: 52)
                    .background(
                        ZStack {
                            Color.white
                            
                            LinearGradient(
                                colors: [
                                    Color.white.opacity(0.5),
                                    Color.pink.opacity(0.2),
                                    Color.white.opacity(0.5)
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        }
                    )
                    .cornerRadius(26)
                    .shadow(color: Color.pink.opacity(0.4), radius: 15, x: 0, y: 8)
                    .overlay(
                        RoundedRectangle(cornerRadius: 26)
                            .stroke(Color.white.opacity(0.5), lineWidth: 1.5)
                    )
                }
                .scaleEffect(isAnimating ? 1.02 : 1.0)
                .animation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: isAnimating)
                
                Spacer()
                    .frame(height: 35)
                
                // Alt bilgi
                HStack(spacing: 5) {
                    Image(systemName: "sparkle")
                        .font(.system(size: 9))
                    Text("Powered by memories & magic")
                        .font(.custom("Bradley Hand", size: 11))
                    Image(systemName: "sparkle")
                        .font(.system(size: 9))
                }
                .foregroundColor(.white.opacity(0.7))
                .padding(.bottom, 20)
            }
        }
        .onAppear {
            isAnimating = true
            startSparkleAnimation()
        }
        .fullScreenCover(isPresented: $showCamera) {
            PhotoboothCameraView()
        }
    }
    
    private func startSparkleAnimation() {
        withAnimation(.linear(duration: 8).repeatForever(autoreverses: false)) {
            sparkleOffset = UIScreen.main.bounds.height
        }
    }
}

// Özellik kartı componenti
struct FeatureCard: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: icon)
                .font(.system(size: 16))
                .foregroundColor(.white)
                .frame(width: 35, height: 35)
                .background(
                    Circle()
                        .fill(Color.white.opacity(0.15))
                        .overlay(
                            Circle()
                                .stroke(Color.white.opacity(0.3), lineWidth: 1)
                        )
                )
            
            Text(text)
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundColor(.white.opacity(0.85))
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 11, weight: .semibold))
                .foregroundColor(.white.opacity(0.5))
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white.opacity(0.12))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.white.opacity(0.25), lineWidth: 1)
                )
                .shadow(color: Color.black.opacity(0.1), radius: 8, x: 0, y: 4)
        )
    }
}

#Preview {
    ContentView()
}
