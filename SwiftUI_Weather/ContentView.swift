
import SwiftUI

struct ContentView: View {
    
    @State private var isNight = false
    
    var body: some View {
        ZStack {
            BackgroundView(isNight: isNight)
            VStack{
                
                CityNameView(cityName: "Khouribga,MA")
                WeatherView(weather : isNight ? "moon.fill" : "cloud.sun.fill",temperature: 11)
                HStack(spacing:10){
                    VerticalWeatherDataView()
                   
            }
            Spacer()
                Button{
                    isNight.toggle()
                }label :{
                    WeatherButton(buttonName: "Change Day Time", backgroundColor: .white, textColor: Color.blue)
                }
                Spacer()
            }
        }
    }
}


#Preview {
    ContentView()
}



struct BackgroundView : View {
    
    var isNight : Bool
    
    var body: some View {
        LinearGradient(colors: [ isNight ? Color("DarkBlue") : .blue,
                                 isNight ? .blue : Color("LightBlue")],
                       startPoint: .topLeading,
                       endPoint: .bottomTrailing)
        .ignoresSafeArea(.all)
    }
}



struct CityNameView: View {
    var cityName : String
    var body: some View {
        Text(cityName)
            .font(.system(size: 32, weight:.medium, design:.default))
            .foregroundColor(.white)
            .padding()
    }
}

struct WeatherView: View {
    var weather : String
    var temperature : Int

    var body: some View {
        VStack(spacing:10){
            Image(systemName: weather)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 150,height: 150)
            Text("\(temperature)°")
                .font(.system(size: 70, weight:.medium))
                .foregroundColor(.white)
        }
        .padding(.bottom,60)
    }
}

struct VerticalWeatherDataView: View {
    var dayTexts : [String] = ["MON","TUE","WED","THU","FRI"]
    var imageWeathers : [String] = ["cloud.sun.fill","cloud.bolt.rain.fill","cloud.sun.rain.fill","cloud.sun.fill","sun.max.fill"]
    var temperatures : [Int] = [11,9,12,17,20]
    var body: some View {
        ForEach(0..<dayTexts.count,id:\.self){index in
            VStack{
                Text(dayTexts[index])
                    .font(.system(size: 14, weight:.medium, design:.default))
                    .foregroundColor(.white)
                    .padding()
                Image(systemName: imageWeathers[index])
                    .renderingMode(.original)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 50,height: 50)
                Text("\(temperatures[index])°")
                    .font(.system(size: 25, weight:.medium))
                    .foregroundColor(.white)
            }
        }
        
    }
}
