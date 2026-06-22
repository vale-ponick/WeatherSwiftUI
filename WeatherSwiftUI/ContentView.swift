//
//  ContentView.swift
//  WeatherSwiftUI
//
//  Created by Валерия Пономарева on 23.06.2026.
//

import SwiftUI

struct ContentView: View { // при нажатии кнопки -> текст меняется
    @State private var city = "" // для хранениея sity
    @State private var weatherText = "Enter city"
    var body: some View {
        VStack {
            Image(systemName: "sun.max")
                .imageScale(.large)
                .foregroundStyle(.tint)
            TextField("Enter sity", text: $city)
            Button("Find weather") { weatherText = "Weather in \(city) + 22'C"
            }
            Text(weatherText)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
