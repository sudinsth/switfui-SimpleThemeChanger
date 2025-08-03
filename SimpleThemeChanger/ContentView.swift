//
//  ContentView.swift
//  SimpleThemeChanger
//
//  Created by Sudin on 05/06/2025.
//

import SwiftUI

struct ContentView: View {
    
    private let timeFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "mm"
        return formatter
    }()
    
    private let timeHourFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "hh"
        return formatter
    }()
    
    let timer = Timer.publish(every: 60, on: .main, in: .common).autoconnect()
    let screenWidth = UIScreen.main.bounds.width
    let screenHeight = UIScreen.main.bounds.height
    
    @State private var toggleTheme = true
    
    private func checkDayNight() -> Bool {
        let hour = Calendar.current.component(.hour, from: Date())
        return (hour >= 6 && hour < 18)
    }
    
    @StateObject private var weatherVM = WeatherViewModel()
    
    
    var body: some View {
        
        ZStack {
            VStack(alignment: .leading) {
                HStack {
                    VStack(alignment: .center, spacing: 8) {
                        TimelineView(
                            .periodic(from: .now, by: 1),
                            content: { context in
                                Text(
                                    context.date,
                                    format: .dateTime
                                        .hour(.twoDigits(amPM: .abbreviated))
                                )
                                .font(
                                    .system(
                                        size: 80,
                                        weight: .bold,
                                        design: .rounded
                                    )
                                )
                                .foregroundColor(toggleTheme ? .black : .orange)
                            }
                        )
                        
                        Rectangle()
                            .fill(Color.white)
                            .frame(width: 100, height: 1.5)
                        
                        TimelineView(
                            .periodic(from: .now, by: 1),
                            content: { context in
                                Text(
                                    context.date,
                                    format: .dateTime.minute(.twoDigits)
                                )
                                .font(
                                    .system(
                                        size: 80,
                                        weight: .bold,
                                        design: .rounded
                                    )
                                )
                                .foregroundColor(.white)
                                
                                
                            }
                        )
                    }
                    
                    Spacer()
                    
                    Toggle("Toggle light", isOn: $toggleTheme)
                        .labelsHidden()
                        .rotationEffect(.degrees(-90))
                        .tint(.black.opacity(0.1))
                    
                    
                    
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 20) {
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(toggleTheme ? .black : .orange)
                        
                        Image(checkDayNight() ? "ic_daylight" : "ic_night")
                            .renderingMode(.template)
                            .resizable()
                            .scaledToFit()
                            .foregroundColor(.white)
                            .tint(.white)
                            .frame(width: 24, height: 24)
                    }.frame(width: 48, height: 48)
                    
                    Rectangle().fill(Color.white).frame(width: 48, height: 1)
                    
                    Text("30°C")
                        .font(.largeTitle)
                        .foregroundColor(.white)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        TimelineView(
                            .periodic(from: .now, by: 1),
                            content: { context in
                                Text(
                                    context.date,
                                    format: .dateTime.weekday(.wide)
                                )
                                .font(.system(size: 20))
                                .foregroundColor(.white)
                            }
                        )
                        
                        TimelineView(
                            .periodic(from: .now, by: 1),
                            content: { context in
                                Text(context.date.formatted(Date.FormatStyle()
                                    .locale(Locale(identifier: "en_US"))
                                    .month(.wide)
                                    .day()))
                                .font(.system(size: 20))
                                .foregroundColor(.white)
                            }
                        )
                    }
                    .padding(
                        EdgeInsets(top: 10, leading: 0, bottom: 18, trailing: 0)
                    )
                    .foregroundColor(.white)
                    
                    HStack(spacing: 40) {
                        Image(systemName: "phone")
                            .resizable()
                            .frame(width: 28, height: 28)
                            .colorInvert()
                        Image(systemName: "envelope.fill")
                            .resizable()
                            .frame(width: 34, height: 25)
                            .colorInvert()
                        Image(systemName: "note.text")
                            .resizable()
                            .frame(width: 28, height: 28)
                            .colorInvert()
                    }
                    
                }
                .font(.system(size: 16))
                
            }
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity,
                alignment: .leading
            )
            .padding(.horizontal, 18)
            .font(.system(size: 52, weight: .regular,design: .rounded))
            .background(
                ZStack {
                    Circle()
                        .fill(
                            toggleTheme ? Color(
                                #colorLiteral(
                                    red: 0.972,
                                    green: 0.804,
                                    blue: 0.008,
                                    alpha: 1
                                )
                            ) : .black
                        )
                        .blur(radius: 90)
                        .frame(width: 700, height: 600)
                        .offset(x: -screenWidth * 0.5, y: -screenHeight * 0.3)
                        .allowsHitTesting(false)
                    
                    Circle()
                        .fill(
                            toggleTheme ? Color(
                                #colorLiteral(
                                    red: 0.9385408759,
                                    green: 0.4062909484,
                                    blue: 0,
                                    alpha: 0.3221460459
                                )
                            ) : .black
                        )
                    
                        .blur(radius: 90)
                        .frame(width: 700, height: 600)
                        .offset(x: screenWidth * 0.5, y: screenHeight * 0.4)
                        .allowsHitTesting(false)
                }
            )
            
        }
        .background(toggleTheme ? .orange : .black)
        .animation(.easeInOut(duration: 0.5), value: toggleTheme)
        .compositingGroup()
        .onAppear {
            toggleTheme = checkDayNight()
        }
        .onReceive(timer) { _ in
            toggleTheme = checkDayNight()
            
        }
        
    }
}

#Preview {
    ContentView()
}



