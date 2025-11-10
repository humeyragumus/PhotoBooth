//
//  NoteAndCustomizationViewsNoteAndCustomizationViews.swift
//  PhotoBooth
//
//  Created by Humeyra Gümüş on 10.11.2025.
//

import SwiftUI

// MARK: - Note Input View
struct NoteInputView: View {
    @Binding var noteText: String
    let onDone: () -> Void
    @FocusState private var isFocused: Bool
    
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
            
            VStack(spacing: 30) {
                Text("Add a Note ✨")
                    .font(.custom("Bradley Hand", size: 32))
                    .foregroundColor(Color(red: 0.7, green: 0.4, blue: 0.6))
                    .padding(.top, 80)
                
                Text("Write a sweet message for your photo strip")
                    .font(.system(size: 16, weight: .regular, design: .rounded))
                    .foregroundColor(Color(red: 0.7, green: 0.5, blue: 0.65))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)
                
                ZStack(alignment: .topLeading) {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.white.opacity(0.8))
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.pink.opacity(0.4), lineWidth: 2)
                        )
                        .shadow(color: .pink.opacity(0.2), radius: 10, x: 0, y: 5)
                    
                    if noteText.isEmpty {
                        Text("Tap here to write your message...")
                            .font(.system(size: 16, weight: .regular, design: .rounded))
                            .foregroundColor(.gray.opacity(0.5))
                            .padding(20)
                    }
                    
                    TextEditor(text: $noteText)
                        .focused($isFocused)
                        .font(.custom("Bradley Hand", size: 18))
                        .foregroundColor(Color(red: 0.5, green: 0.4, blue: 0.5))
                        .scrollContentBackground(.hidden)
                        .background(Color.clear)
                        .padding(15)
                        .frame(height: 180)
                }
                .frame(maxWidth: .infinity)
                .frame(height: 180)
                .padding(.horizontal, 30)
                .contentShape(Rectangle())
                .onTapGesture {
                    isFocused = true
                }
                
                Text("\(noteText.count)/150 characters")
                    .font(.system(size: 14, weight: .regular, design: .rounded))
                    .foregroundColor(Color(red: 0.7, green: 0.5, blue: 0.65).opacity(0.7))
                
                Spacer()
                
                HStack(spacing: 15) {
                    Button(action: {
                        noteText = ""
                        isFocused = false
                        onDone()
                    }) {
                        Text("Skip")
                            .font(.system(size: 17, weight: .semibold, design: .rounded))
                            .foregroundColor(Color(red: 0.7, green: 0.5, blue: 0.65))
                            .frame(maxWidth: .infinity)
                            .frame(height: 55)
                            .background(Color.white.opacity(0.7))
                            .cornerRadius(27.5)
                            .overlay(
                                RoundedRectangle(cornerRadius: 27.5)
                                    .stroke(Color.pink.opacity(0.3), lineWidth: 1.5)
                            )
                    }
                    
                    Button(action: {
                        isFocused = false
                        onDone()
                    }) {
                        Text("Done")
                            .font(.system(size: 17, weight: .semibold, design: .rounded))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 55)
                            .background(
                                LinearGradient(
                                    colors: [Color(red: 0.9, green: 0.4, blue: 0.6), Color(red: 0.8, green: 0.3, blue: 0.65)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(27.5)
                            .shadow(color: Color.pink.opacity(0.4), radius: 10, x: 0, y: 5)
                    }
                }
                .padding(.horizontal, 30)
                .padding(.bottom, 40)
            }
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                isFocused = true
            }
        }
        .onChange(of: noteText) { oldValue, newValue in
            if newValue.count > 150 {
                noteText = String(newValue.prefix(150))
            }
        }
    }
}
// MARK: - Customization View
struct CustomizationView: View {
    @Binding var stripColor: StripColor
    @Binding var bgColor: BGColor
    @Binding var showDateStamp: Bool
    let onDone: () -> Void
    
    var body: some View {
        ZStack {
            // Pembe gradient arka plan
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
                        .fill(Color.pink.opacity(0.12))
                        .frame(width: 120, height: 120)
                        .offset(x: -40, y: -30)
                    Spacer()
                }
                Spacer()
                HStack {
                    Spacer()
                    Circle()
                        .fill(Color.purple.opacity(0.08))
                        .frame(width: 150, height: 150)
                        .offset(x: 50, y: 40)
                }
            }
            
            ScrollView {
                VStack(spacing: 30) {
                    // Başlık
                    VStack(spacing: 8) {
                        HStack(spacing: 8) {
                            Image(systemName: "paintpalette.fill")
                                .font(.system(size: 28))
                            Text("Customize")
                                .font(.custom("Georgia", size: 32))
                                .fontWeight(.bold)
                        }
                        .foregroundColor(Color(red: 0.7, green: 0.4, blue: 0.6))
                        
                        Text("your photostrip")
                            .font(.custom("Bradley Hand", size: 22))
                            .foregroundColor(Color(red: 0.7, green: 0.5, blue: 0.65))
                    }
                    .padding(.top, 60)
                    
                    // Photostrip Color Card
                    VStack(alignment: .leading, spacing: 18) {
                        HStack {
                            Image(systemName: "photo.stack.fill")
                                .font(.system(size: 18))
                            Text("Photostrip Border")
                                .font(.custom("Georgia", size: 18))
                                .fontWeight(.semibold)
                        }
                        .foregroundColor(Color(red: 0.6, green: 0.5, blue: 0.65))
                        
                        HStack(spacing: 18) {
                            ColorButton(color: StripColor.vintage.color, isSelected: stripColor == .vintage) {
                                stripColor = .vintage
                            }
                            ColorButton(color: StripColor.lavender.color, isSelected: stripColor == .lavender) {
                                stripColor = .lavender
                            }
                            ColorButton(color: StripColor.pink.color, isSelected: stripColor == .pink) {
                                stripColor = .pink
                            }
                            ColorButton(color: StripColor.black.color, isSelected: stripColor == .black) {
                                stripColor = .black
                            }
                        }
                    }
                    .padding(25)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white.opacity(0.7))
                            .shadow(color: Color.pink.opacity(0.2), radius: 15, x: 0, y: 8)
                    )
                    .padding(.horizontal, 25)
                    
                    // Background Color Card
                    VStack(alignment: .leading, spacing: 18) {
                        HStack {
                            Image(systemName: "square.fill.on.square.fill")
                                .font(.system(size: 18))
                            Text("Background Paper")
                                .font(.custom("Georgia", size: 18))
                                .fontWeight(.semibold)
                        }
                        .foregroundColor(Color(red: 0.6, green: 0.5, blue: 0.65))
                        
                        HStack(spacing: 18) {
                            ColorButton(color: BGColor.vintage.color, isSelected: bgColor == .vintage) {
                                bgColor = .vintage
                            }
                            ColorButton(color: BGColor.mint.color, isSelected: bgColor == .mint) {
                                bgColor = .mint
                            }
                            ColorButton(color: BGColor.blush.color, isSelected: bgColor == .blush) {
                                bgColor = .blush
                            }
                            ColorButton(color: BGColor.cream.color, isSelected: bgColor == .cream) {
                                bgColor = .cream
                            }
                        }
                    }
                    .padding(25)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white.opacity(0.7))
                            .shadow(color: Color.pink.opacity(0.2), radius: 15, x: 0, y: 8)
                    )
                    .padding(.horizontal, 25)
                    
                    // Date stamp toggle card
                    HStack {
                        VStack(alignment: .leading, spacing: 5) {
                            HStack {
                                Image(systemName: "calendar")
                                    .font(.system(size: 18))
                                Text("Date Stamp")
                                    .font(.custom("Georgia", size: 18))
                                    .fontWeight(.semibold)
                            }
                            .foregroundColor(Color(red: 0.6, green: 0.5, blue: 0.65))
                            
                            Text("Show date on photo strip")
                                .font(.system(size: 13, weight: .regular, design: .rounded))
                                .foregroundColor(Color(red: 0.6, green: 0.5, blue: 0.65).opacity(0.7))
                        }
                        
                        Spacer()
                        
                        Toggle("", isOn: $showDateStamp)
                            .toggleStyle(SwitchToggleStyle(tint: Color(red: 0.9, green: 0.4, blue: 0.6)))
                            .labelsHidden()
                    }
                    .padding(25)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white.opacity(0.7))
                            .shadow(color: Color.pink.opacity(0.2), radius: 15, x: 0, y: 8)
                    )
                    .padding(.horizontal, 25)
                    
                    Spacer()
                        .frame(height: 20)
                    
                    // Continue button
                    Button(action: onDone) {
                        HStack(spacing: 12) {
                            Text("Continue")
                                .font(.system(size: 18, weight: .bold, design: .rounded))
                            Image(systemName: "arrow.right.circle.fill")
                                .font(.system(size: 22))
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 58)
                        .background(
                            LinearGradient(
                                colors: [Color(red: 0.9, green: 0.4, blue: 0.6), Color(red: 0.8, green: 0.3, blue: 0.65)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(29)
                        .shadow(color: Color.pink.opacity(0.4), radius: 15, x: 0, y: 8)
                    }
                    .padding(.horizontal, 25)
                    .padding(.bottom, 40)
                }
            }
        }
    }
}

struct ColorButton: View {
    let color: Color
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            ZStack {
                // Dış halka
                Circle()
                    .fill(color)
                    .frame(width: 58, height: 58)
                    .overlay(
                        Circle()
                            .stroke(
                                isSelected ?
                                LinearGradient(
                                    colors: [Color(red: 0.9, green: 0.4, blue: 0.6), Color(red: 0.8, green: 0.3, blue: 0.65)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ) :
                                LinearGradient(
                                    colors: [Color.gray.opacity(0.3), Color.gray.opacity(0.3)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: isSelected ? 3.5 : 2
                            )
                    )
                    .shadow(color: isSelected ? Color.pink.opacity(0.4) : Color.clear, radius: 10, x: 0, y: 5)
                
                // Checkmark
                if isSelected {
                    ZStack {
                        Circle()
                            .fill(Color.white.opacity(0.9))
                            .frame(width: 24, height: 24)
                        
                        Image(systemName: "checkmark")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(color == Color.black || color == StripColor.vintage.color ? .white : Color(red: 0.9, green: 0.4, blue: 0.6))
                    }
                }
            }
            .scaleEffect(isSelected ? 1.05 : 1.0)
            .animation(.spring(response: 0.3), value: isSelected)
        }
    }
}

// MARK: - Color Enums
enum StripColor {
    case vintage, lavender, pink, black
    
    var uiColor: UIColor {
        switch self {
        case .vintage: return UIColor(red: 0.58, green: 0.44, blue: 0.32, alpha: 1.0)
        case .lavender: return UIColor(red: 0.7, green: 0.65, blue: 0.82, alpha: 1.0)
        case .pink: return UIColor(red: 0.9, green: 0.7, blue: 0.78, alpha: 1.0)
        case .black: return UIColor.black
        }
    }
    
    var color: Color {
        Color(uiColor: uiColor)
    }
}

enum BGColor {
    case vintage, mint, blush, cream
    
    var uiColor: UIColor {
        switch self {
        case .vintage: return UIColor(red: 0.96, green: 0.94, blue: 0.91, alpha: 1.0)
        case .mint: return UIColor(red: 0.88, green: 0.95, blue: 0.93, alpha: 1.0)
        case .blush: return UIColor(red: 0.98, green: 0.92, blue: 0.93, alpha: 1.0)
        case .cream: return UIColor(red: 0.98, green: 0.96, blue: 0.89, alpha: 1.0)
        }
    }
    
    var color: Color {
        Color(uiColor: uiColor)
    }
}
