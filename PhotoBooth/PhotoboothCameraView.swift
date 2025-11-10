// PhotoboothCameraView.swift
import SwiftUI
import AVFoundation
import CoreImage

struct PhotoboothCameraView: View {
    @StateObject private var cameraManager = CameraManager()
    @State private var capturedImages: [UIImage] = []
    @State private var countdown: Int = 3
    @State private var isCountingDown = false
    @State private var showFlash = false
    @State private var currentPhotoNumber = 1
    @State private var showPreview = false
    @State private var autoCapturing = false
    @State private var noteText = ""
    @State private var showNoteInput = false
    @State private var showCustomization = false
    @State private var selectedStripColor: StripColor = .vintage
    @State private var selectedBgColor: BGColor = .vintage
    @State private var showDateStamp = true
    @Environment(\.dismiss) var dismiss
    
    private let ciContext = CIContext()
    
    var body: some View {
        ZStack {
            // Gerçek kamera görünümü
            CameraPreviewView(session: cameraManager.session)
                .ignoresSafeArea()
            
            // Üst gradient overlay
            VStack {
                LinearGradient(
                    colors: [Color.black.opacity(0.6), Color.clear],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 150)
                Spacer()
            }
            .ignoresSafeArea()
            
            // Alt gradient overlay
            VStack {
                Spacer()
                LinearGradient(
                    colors: [Color.clear, Color.black.opacity(0.6)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 200)
            }
            .ignoresSafeArea()
            
            VStack {
                // Üst bar
                HStack {
                    Button(action: {
                        cameraManager.stopSession()
                        dismiss()
                    }) {
                        ZStack {
                            Circle()
                                .fill(Color.white.opacity(0.2))
                                .frame(width: 44, height: 44)
                                .overlay(
                                    Circle()
                                        .stroke(Color.white.opacity(0.3), lineWidth: 1.5)
                                )
                            
                            Image(systemName: "xmark")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                        }
                    }
                    
                    Spacer()
                    
                    // Fotoğraf sayacı
                    HStack(spacing: 8) {
                        ForEach(1...3, id: \.self) { number in
                            Circle()
                                .fill(number <= capturedImages.count ?
                                      LinearGradient(colors: [Color(red: 0.9, green: 0.4, blue: 0.6), Color(red: 0.8, green: 0.3, blue: 0.65)], startPoint: .topLeading, endPoint: .bottomTrailing) :
                                      LinearGradient(colors: [Color.white.opacity(0.3), Color.white.opacity(0.3)], startPoint: .topLeading, endPoint: .bottomTrailing))
                                .frame(width: 12, height: 12)
                                .overlay(
                                    Circle()
                                        .stroke(Color.white.opacity(0.5), lineWidth: 1)
                                )
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(
                        Capsule()
                            .fill(Color.white.opacity(0.15))
                            .overlay(
                                Capsule()
                                    .stroke(Color.white.opacity(0.3), lineWidth: 1.5)
                            )
                    )
                    .shadow(color: Color.pink.opacity(0.3), radius: 10, x: 0, y: 5)
                    
                    Spacer()
                    
                    Color.clear
                        .frame(width: 44, height: 44)
                }
                .padding(.horizontal, 20)
                .padding(.top, 50)
                
                Spacer()
                
                // Geri sayım veya fotoğraf numarası
                if isCountingDown {
                    ZStack {
                        Circle()
                            .fill(Color.white.opacity(0.1))
                            .frame(width: 160, height: 160)
                            .overlay(
                                Circle()
                                    .stroke(
                                        LinearGradient(
                                            colors: [Color.pink, Color.purple],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        ),
                                        lineWidth: 4
                                    )
                            )
                            .blur(radius: countdown == 0 ? 10 : 0)
                        
                        Text("\(countdown)")
                            .font(.system(size: 100, weight: .bold, design: .rounded))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [Color.white, Color.white.opacity(0.8)],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .shadow(color: Color.pink.opacity(0.8), radius: 20, x: 0, y: 0)
                            .scaleEffect(countdown == 0 ? 1.5 : 1.0)
                            .opacity(countdown == 0 ? 0 : 1)
                    }
                } else if !showPreview && autoCapturing {
                    VStack(spacing: 15) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.white.opacity(0.12))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.white.opacity(0.3), lineWidth: 2)
                                )
                                .frame(width: 200, height: 120)
                            
                            VStack(spacing: 8) {
                                Text("Photo \(currentPhotoNumber) of 3")
                                    .font(.custom("Georgia", size: 22))
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                                
                                HStack(spacing: 5) {
                                    Image(systemName: "sparkles")
                                        .font(.system(size: 14))
                                    Text("Get ready...")
                                        .font(.custom("Bradley Hand", size: 16))
                                    Image(systemName: "sparkles")
                                        .font(.system(size: 14))
                                }
                                .foregroundColor(.white.opacity(0.9))
                            }
                        }
                        .shadow(color: Color.pink.opacity(0.4), radius: 20, x: 0, y: 10)
                    }
                } else if !showPreview {
                    VStack(spacing: 15) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.white.opacity(0.12))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.white.opacity(0.3), lineWidth: 2)
                                )
                                .frame(width: 240, height: 130)
                            
                            VStack(spacing: 10) {
                                HStack(spacing: 8) {
                                    Image(systemName: "camera.aperture")
                                        .font(.system(size: 24))
                                    Text("Ready!")
                                        .font(.custom("Georgia", size: 24))
                                        .fontWeight(.semibold)
                                }
                                .foregroundColor(.white)
                                
                                Text("Press to start 3-photo session")
                                    .font(.custom("Bradley Hand", size: 15))
                                    .foregroundColor(.white.opacity(0.9))
                                    .multilineTextAlignment(.center)
                            }
                        }
                        .shadow(color: Color.pink.opacity(0.4), radius: 20, x: 0, y: 10)
                    }
                }
                
                Spacer()
                
                // Çekim butonu
                if !showPreview {
                    HStack(spacing: 40) {
                        Spacer()
                        
                        Button(action: {
                            if !autoCapturing {
                                autoCapturing = true
                                startAutoCapture()
                            }
                        }) {
                            ZStack {
                                Circle()
                                    .stroke(Color.white, lineWidth: 5)
                                    .frame(width: 85, height: 85)
                                    .shadow(color: Color.pink.opacity(0.5), radius: 15, x: 0, y: 5)
                                
                                Circle()
                                    .fill(
                                        LinearGradient(
                                            colors: [Color(red: 0.95, green: 0.5, blue: 0.65), Color(red: 0.85, green: 0.35, blue: 0.7)],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 70, height: 70)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.white.opacity(0.3), lineWidth: 2)
                                    )
                                    .shadow(color: Color.pink.opacity(0.6), radius: 10, x: 0, y: 5)
                                
                                if isCountingDown {
                                    ProgressView()
                                        .tint(.white)
                                        .scaleEffect(1.2)
                                } else {
                                    Image(systemName: "camera.fill")
                                        .font(.system(size: 28))
                                        .foregroundColor(.white)
                                        .shadow(color: .black.opacity(0.3), radius: 3, x: 0, y: 2)
                                }
                            }
                        }
                        .disabled(autoCapturing)
                        .scaleEffect(isCountingDown ? 0.95 : 1.0)
                        .animation(.easeInOut(duration: 0.2), value: isCountingDown)
                        
                        Spacer()
                    }
                    .padding(.bottom, 50)
                }
            }
            
            // Flash effect
            if showFlash {
                Color.white
                    .ignoresSafeArea()
                    .transition(.opacity)
            }
            
            // Not Input ekranı
            if showNoteInput {
                NoteInputView(noteText: $noteText, onDone: {
                    showNoteInput = false
                    showCustomization = true
                })
                .transition(.move(edge: .bottom))
            }
            
            // Customization ekranı
            if showCustomization {
                CustomizationView(
                    stripColor: $selectedStripColor,
                    bgColor: $selectedBgColor,
                    showDateStamp: $showDateStamp,
                    onDone: {
                        showCustomization = false
                        showPreview = true
                    }
                )
                .transition(.move(edge: .bottom))
            }
            
            // Preview ekranı
            if showPreview {
                PhotoStripPreview(
                    images: capturedImages,
                    noteText: noteText,
                    stripColor: selectedStripColor,
                    bgColor: selectedBgColor,
                    showDateStamp: showDateStamp,
                    onRetake: {
                        resetCapture()
                    },
                    onSave: {
                        savePhotoStrip()
                    }
                )
                .transition(.move(edge: .bottom))
            }
        }
        .animation(.easeInOut(duration: 0.3), value: showFlash)
        .animation(.spring(), value: showPreview)
        .animation(.spring(), value: showNoteInput)
        .animation(.spring(), value: showCustomization)
        .onAppear {
            cameraManager.checkPermissions()
        }
    }
    
    private func startAutoCapture() {
        currentPhotoNumber = 1
        startCountdownAndCapture()
    }
    
    private func startCountdownAndCapture() {
        isCountingDown = true
        countdown = 3
        
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
            if countdown > 0 {
                countdown -= 1
            } else {
                timer.invalidate()
                capturePhoto()
            }
        }
    }
    
    private func capturePhoto() {
        showFlash = true
        
        cameraManager.capturePhoto { image in
            DispatchQueue.main.async {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
                    showFlash = false
                }
                
                if let capturedImage = image {
                    let orientedImage = capturedImage.fixOrientation()
                    let vintageImage = applyVintageFilter(to: orientedImage)
                    capturedImages.append(vintageImage)
                    
                    if capturedImages.count < 3 {
                        currentPhotoNumber += 1
                        isCountingDown = false
                        
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                            startCountdownAndCapture()
                        }
                    } else {
                        autoCapturing = false
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            showNoteInput = true
                        }
                    }
                }
            }
        }
    }
    
    private func resetCapture() {
        capturedImages.removeAll()
        currentPhotoNumber = 1
        noteText = ""
        showPreview = false
        showNoteInput = false
        showCustomization = false
        autoCapturing = false
        selectedStripColor = .vintage
        selectedBgColor = .vintage
        showDateStamp = true
        cameraManager.startSession()
    }
    
    private func savePhotoStrip() {
        let stripImage = createPhotoStrip(
            images: capturedImages,
            note: noteText,
            stripColor: selectedStripColor,
            bgColor: selectedBgColor,
            showDate: showDateStamp
        )
        
        UIImageWriteToSavedPhotosAlbum(stripImage, nil, nil, nil)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            cameraManager.stopSession()
            dismiss()
        }
    }
    
    private func applyVintageFilter(to image: UIImage) -> UIImage {
        guard let input = CIImage(image: image) else { return image }
        
        guard let filter = CIFilter(name: "CIPhotoEffectMono") else { return image }
        filter.setValue(input, forKey: kCIInputImageKey)
        
        guard let output = filter.outputImage,
              let cgimg = ciContext.createCGImage(output, from: output.extent)
        else { return image }
        
        return UIImage(cgImage: cgimg, scale: image.scale, orientation: image.imageOrientation)
    }
    
    private func createPhotoStrip(images: [UIImage], note: String, stripColor: StripColor, bgColor: BGColor, showDate: Bool) -> UIImage {
        let stripWidth: CGFloat = 400
        let photoHeight: CGFloat = 280
        let spacing: CGFloat = 15
        let padding: CGFloat = 25
        let noteHeight: CGFloat = note.isEmpty ? 0 : 100
        let bottomSpace: CGFloat = showDate ? 80 : 40
        let stripHeight = (photoHeight * 3) + (spacing * 2) + (padding * 2) + bottomSpace + noteHeight
        
        let renderer = UIGraphicsImageRenderer(size: CGSize(width: stripWidth, height: stripHeight))
        
        return renderer.image { context in
            bgColor.uiColor.setFill()
            context.fill(CGRect(x: 0, y: 0, width: stripWidth, height: stripHeight))
            
            let borderWidth: CGFloat = 3
            stripColor.uiColor.setStroke()
            let borderPath = UIBezierPath(roundedRect: CGRect(x: borderWidth/2, y: borderWidth/2, width: stripWidth - borderWidth, height: stripHeight - borderWidth), cornerRadius: 15)
            borderPath.lineWidth = borderWidth
            borderPath.stroke()
            
            for (index, image) in images.enumerated() {
                let yPosition = padding + (photoHeight + spacing) * CGFloat(index)
                let photoRect = CGRect(x: padding, y: yPosition, width: stripWidth - (padding * 2), height: photoHeight)
                
                stripColor.uiColor.setStroke()
                let photoPath = UIBezierPath(roundedRect: photoRect.insetBy(dx: -2, dy: -2), cornerRadius: 8)
                photoPath.lineWidth = 2
                photoPath.stroke()
                
                image.draw(in: photoRect)
            }
            
            var currentY = padding + (photoHeight + spacing) * 3 + 20
            
            if !note.isEmpty {
                let noteRect = CGRect(x: padding + 10, y: currentY, width: stripWidth - (padding * 2) - 20, height: noteHeight - 20)
                
                let paragraphStyle = NSMutableParagraphStyle()
                paragraphStyle.alignment = .center
                paragraphStyle.lineSpacing = 4
                
                let noteAttributes: [NSAttributedString.Key: Any] = [
                    .font: UIFont(name: "Bradley Hand", size: 16) ?? UIFont.systemFont(ofSize: 16, weight: .regular),
                    .foregroundColor: stripColor.uiColor,
                    .paragraphStyle: paragraphStyle
                ]
                
                note.draw(in: noteRect, withAttributes: noteAttributes)
                currentY += noteHeight
            }
            
            if showDate {
                let titleAttributes: [NSAttributedString.Key: Any] = [
                    .font: UIFont(name: "Georgia", size: 16) ?? UIFont.systemFont(ofSize: 16, weight: .medium),
                    .foregroundColor: stripColor.uiColor.withAlphaComponent(0.7)
                ]
                let title = "Vintage Photobooth"
                let titleSize = title.size(withAttributes: titleAttributes)
                title.draw(at: CGPoint(x: (stripWidth - titleSize.width) / 2, y: currentY), withAttributes: titleAttributes)
                
                let dateFormatter = DateFormatter()
                dateFormatter.dateFormat = "MMMM d, yyyy"
                let dateString = dateFormatter.string(from: Date())
                
                let dateAttributes: [NSAttributedString.Key: Any] = [
                    .font: UIFont(name: "Bradley Hand", size: 13) ?? UIFont.systemFont(ofSize: 13, weight: .regular),
                    .foregroundColor: stripColor.uiColor.withAlphaComponent(0.6)
                ]
                let dateSize = dateString.size(withAttributes: dateAttributes)
                dateString.draw(at: CGPoint(x: (stripWidth - dateSize.width) / 2, y: currentY + 22), withAttributes: dateAttributes)
            }
        }
    }
}

extension UIImage {
    func fixOrientation() -> UIImage {
        if imageOrientation == .up {
            return self
        }
        
        UIGraphicsBeginImageContextWithOptions(size, false, scale)
        draw(in: CGRect(origin: .zero, size: size))
        let normalizedImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return normalizedImage ?? self
    }
}
