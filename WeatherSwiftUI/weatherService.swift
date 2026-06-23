//
//  weatherService.swift
//  WeatherSwiftUI
//
//  Created by Валерия Пономарева on 23.06.2026.
//

import Foundation

class WeatherService {
    private let apiKey = "..." // пока заглушка
    private let baseURL = "https://api.openweathermap.org/data/2.5/weather"

    func getCoordinates(for city: String) {
        let urlString = "http://api.openweathermap.org/geo/1.0/direct?q=\(city)&appid=\(apiKey)"
        print("📍 Запрос координат: \(urlString)")
        // здесь будет запрос
    }
    
    func fetchWeather(for city: String) {
        // здесь будет запрос погоды
    }
}
