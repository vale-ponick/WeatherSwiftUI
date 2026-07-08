//
//  service.swift
//  WeatherSwiftUI
//
//  Created by Валерия Пономарева on 23.06.2026.
//

import Foundation

class WeatherService {
    // Замени "..." на свой реальный ключ OpenWeatherMap
    private let apiKey = "7eaf49d116daf96746c99869c5edde16"
    
    func getCoordinates(for city: String) {
        // Формируем URL для геокодинга
        let urlString = "https://api.openweathermap.org/geo/1.0/direct?q=\(city)&appid=\(apiKey)"
        print("📍 Запрос координат: \(urlString)")
        
        // Создаём URL из строки
        guard let url = URL(string: urlString) else {
            print("❌ Неверный URL")
            return
        }
        
        // Отправляем запрос
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print("❌ Ошибка запроса: \(error.localizedDescription)")
                return
            }
            
            guard let data = data else {
                print("❌ Нет данных")
                return
            }
            
            // Выводим сырые данные в консоль (проверка)
            print("✅ Данные получены: \(data)")
        }
        task.resume()
    }
    func fetchWeather(for city: String) {
        let encodedCity = city.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? city
        let urlString = "https://api.openweathermap.org/data/2.5/weather?q=\(encodedCity)&appid=\(apiKey)&units=metric"
        
        print("🌐 Запрос погоды: \(urlString)")
        
        guard let url = URL(string: urlString) else {
            print("❌ Неверный URL")
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print("❌ Ошибка сети: \(error.localizedDescription)")
                return
            }
            
            guard let data = data else {
                print("❌ Нет данных")
                return
            }
            
            // Пытаемся прочитать JSON как строку
            if let jsonString = String(data: data, encoding: .utf8) {
                print("📦 Получен JSON: \(jsonString)")
            } else {
                print("❌ Не удалось прочитать данные")
            }
        }
        task.resume()
    }
}
