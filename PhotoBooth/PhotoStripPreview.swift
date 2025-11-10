//
//  PhotoStripPreview.swift
//  PhotoBooth
//
//  Created by Humeyra Gümüş on 10.11.2025.
//

import SwiftUI

struct PhotoStripPreview: View {
    let images: [UIImage]
    let noteText: String
    let stripColor: StripColor
    let bgColor: BGColor
    let showDateStamp: Bool
    let onRetake: () -> Void
    let onSave: () -> Void
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 1.0, green: 0.95, blue: 0.97),
                    Color(red: 0.98, green: 0.93, blue: 0.95),
                    Color(red: 0.95, green: 0.90, blue: 0.93)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            // Dekoratif desenler
            VStack {
                HStack {
                    Circle()
                        .fill(Color.pink.opacity(0.15))
                        .frame(width: 100, height: 100)
                        .offset(x: -30, y: -20)
                    Spacer()
                }
                Spacer()
                HStack {
                    Spacer()
                    Circle()
                        .fill(Color.purple.opacity(0.1))
                        .frame(width: 140, height: 140)
                        .offset(x: 50, y: 30)
                }
            }
            
            ScrollView {
                VStack(spacing: 35) {
                    HStack {
                        Image(systemName: "checkmark.circle.fill")
                            .font(.system(size: 26))
                            .foregroundColor(Color(red: 0.7, green: 0.6, blue: 0.85))
                        Text("Photo is printing")
                            .font(.custom("Bradley Hand", size: 28))
                            .foregroundColor(Color(red: 0.7, green: 0.6, blue: 0.85))
                    }
                    .padding(.top, 70)
                    
                    // Fotoğraf şeridi
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(bgColor.color)
                            .shadow(color: Color.pink.opacity(0.3), radius: 25, x: 0, y: 15)
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(stripColor.color, lineWidth: 3)
                            )
                        
                        VStack(spacing: 12) {
                            ForEach(0..<images.count, id: \.self) { index in
                                Image(uiImage: images[index])
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 280, height: 180)
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(stripColor.color, lineWidth: 2)
                                    )
                            }
                            
                            // Not
                            if !noteText.isEmpty {
                                Text(noteText)
                                    .font(.custom("Bradley Hand", size: 17))
                                    .foregroundColor(stripColor.color)
                                    .multilineTextAlignment(.center)
                                    .padding(.horizontal, 25)
                                    .padding(.vertical, 15)
                                    .lineSpacing(5)
                            }
                            
                            // Tarih ve logo
                            if showDateStamp {
                                VStack(spacing: 5) {
                                    Text("Vintage Photobooth")
                                        .font(.custom("Georgia", size: 15))
                                        .foregroundColor(stripColor.color.opacity(0.7))
                                    Text(Date(), format: .dateTime.month(.wide).day().year())
                                        .font(.custom("Bradley Hand", size: 13))
                                        .foregroundColor(stripColor.color.opacity(0.6))
                                }
                                .padding(.vertical, 10)
                            }
                        }
                        .padding(20)
                    }
                    .frame(width: 320)
                    
                    // Butonlar
                    HStack(spacing: 15) {
                        Button(action: onRetake) {
                            HStack {
                                Image(systemName: "arrow.clockwise")
                                Text("Retake")
                            }
                            .font(.system(size: 17, weight: .semibold, design: .rounded))
                            .foregroundColor(Color(red: 0.7, green: 0.5, blue: 0.65))
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(Color.white.opacity(0.7))
                            .cornerRadius(28)
                            .overlay(
                                RoundedRectangle(cornerRadius: 28)
                                    .stroke(Color.pink.opacity(0.3), lineWidth: 1.5)
                            )
                        }
                        
                        Button(action: onSave) {
                            HStack {
                                Image(systemName: "arrow.down.doc.fill")
                                Text("Collect Photo")
                            }
                            .font(.system(size: 17, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 56)
                            .background(
                                LinearGradient(
                                    colors: [Color(red: 0.9, green: 0.4, blue: 0.6), Color(red: 0.8, green: 0.3, blue: 0.65)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(28)
                            .shadow(color: Color.pink.opacity(0.4), radius: 10, x: 0, y: 5)
                        }
                    }
                    .padding(.horizontal, 30)
                    .padding(.bottom, 40)
                }
            }
        }
    }
}
