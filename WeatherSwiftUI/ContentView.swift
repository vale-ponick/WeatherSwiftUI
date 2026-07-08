//
//  ContentView.swift
//  WeatherSwiftUI
//
//  Created by Валерия Пономарева on 23.06.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var city = ""
    @State private var weatherText = "Введите город"

    var body: some View {
        VStack {
            TextField("Город", text: $city)
                .textFieldStyle(.roundedBorder)
                .padding()
            Button("Узнать погоду") {
                let service = WeatherService()
                service.getCoordinates(for: city)
                weatherText = "Ищем координаты для \(city)..."
            }
            Text(weatherText)
                .padding()
        }
        .padding()
        .frame(width: 300, height: 200)
    }
}
