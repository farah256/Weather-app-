//
//  WeatherButton.swift
//  SwiftUI_Weather
//
//  Created by farah on 4/12/2025.
//

import SwiftUI

struct WeatherButton: View {
    var buttonName : String
    var backgroundColor : Color
    var textColor : Color
    var body: some View {
        Text(buttonName)
            .frame(width: 280,height: 50)
            .background(backgroundColor)
            .font(.system(size: 20,weight: .bold))
            .foregroundColor(textColor)
            .cornerRadius(10)
    }
}
