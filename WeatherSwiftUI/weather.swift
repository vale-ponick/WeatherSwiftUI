//
//  weather.swift
//  WeatherSwiftUI
//
//  Created by Валерия Пономарева on 23.06.2026.
//

import Foundation

struct WeatherResponse: Codable {
    let name: String
    let main: MainData
    let weather: [WeatherDescription]
}

struct MainData: Codable {
    let temp: Double
    let humidity: Int
}

struct WeatherDescription: Codable {
    let description: String
}

struct Weather { // data model fot display in UI
    let city: String
    let temperature: Double
    let description: String
    let humidity: Int
}
 

