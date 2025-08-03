//
//  WeatherViewModel.swift
//  SimpleThemeChanger
//
//  Created by Sudin on 03/08/2025.
//

import SwiftUI

@MainActor
class WeatherViewModel: ObservableObject {
    @Published var temperature: Double? = nil
    private let weatherService = WeatherService()
    
    func fetchWeather() async {
        do {
            let weather = try await weatherService.fetchWeather(for: "Kathmandu");
            temperature = weather.main.temp
            
        } catch {
            print("Error fetching weather: ", error)
        }
    }
}
