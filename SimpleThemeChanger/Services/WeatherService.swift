//
//  WeatherService.swift
//  SimpleThemeChanger
//
//  Created by Sudin on 03/08/2025.
//

import Foundation

struct WeatherService {
    private let apiKey = ""
    
    func fetchWeather(for city: String) async throws -> WeatherResponse {
        let urlString = "https://api.openweathermap.org/data/3.0/onecall?lat=27.7172&lon=85.3240&appid=\(apiKey)&units=metric"
        
        guard let url = URL(string: urlString) else {
            throw URLError(.badURL)
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(WeatherResponse.self, from: data)
    }
}
