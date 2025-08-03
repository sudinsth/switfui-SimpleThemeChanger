//
//  WeatherResponse.swift
//  SimpleThemeChanger
//
//  Created by Sudin on 03/08/2025.
//

struct WeatherResponse: Decodable {
    let main: Main
}

struct Main: Decodable {
    let temp: Double
}
