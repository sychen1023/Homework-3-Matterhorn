//
//  ContentView.swift
//  Homework 3
//
//  Created by 陳宣燁 on 2025/10/2.
//

import SwiftUI
import MapKit

// 價格
struct Price: View {
    var body: some View {
        Text("價格")
            .font(.title)
        Text("""
            成人：CHF 56.00
            半價卡 / SwissPass：CHF 28.00
            16歲以下：CHF 28.00
            """)
        .padding(.bottom, 10)
    }
}

//  天氣
struct DayForecast: View {
    let date: String
    let icon: String
    let color: Color
    let max: Int
    let min: Int
    
    var body: some View {
        VStack {
            Text(date)
                .font(.title2)
            
            Image(systemName: icon)
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 60)
                .foregroundStyle(color)
            
            VStack (alignment: .leading) {
                Text("最高溫：\(max)")
                Text("最低溫：\(min)")
            }
            .padding(.leading, 5)
            .padding(.trailing, 5)
        }
        .padding(10)
        .background(Color.secondary.opacity(0.1))
        .cornerRadius(20)
    }
}

struct WeatherForecast: View {
    var body: some View {
        Text("天氣")
            .font(.title)
            .padding(.bottom, -5)
        
        ScrollView(.horizontal) {
            HStack {
                DayForecast(date: "今日", icon: "sun.max", color: .yellow, max: 8, min: 1)
                DayForecast(date: "明日", icon: "sun.rain", color: .yellow, max: 6, min: -1)
                DayForecast(date: "10/4", icon: "cloud", color: .gray, max: 5, min: -2)
                DayForecast(date: "10/5", icon: "sun.min", color: .yellow, max: 9, min: 3)
                DayForecast(date: "10/6", icon: "cloud.rain", color: .gray, max: 4, min: -3)
            }
            .padding(.bottom, 5)
        }
    }
}

//  地圖
struct MatterhornLocation: View {
    var body: some View {
        Text("地圖")
            .font(.title)
            .padding(.bottom, -5)
        Map(initialPosition: .region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 46.022422, longitude: 7.751748),
                span: MKCoordinateSpan(latitudeDelta: 0.005, longitudeDelta: 0.005)
            )
        )) {
            Marker("Matterhorn", coordinate: CLLocationCoordinate2D(latitude: 46.022422, longitude: 7.751748))
        }
        .frame(height: 360)
        .cornerRadius(20)
        .padding(.bottom, 5)
    }
}

//  廣告
struct OtherPlacePicture: View {
    let name: String
    let picture: String
    
    var body: some View {
        ZStack (alignment: .bottomLeading) {
            Image(picture)
                .resizable()
                .scaledToFit()
                .frame(height: 240)
                .cornerRadius(20)
            Text(name)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundStyle(.white)
                .padding(10)
        }
    }
}

struct OtherPlaces: View {
    var body: some View {
        Text("其他人也看了")
            .font(.title)
            .padding(.bottom, -5)
        ScrollView(.horizontal) {
            HStack {
                OtherPlacePicture(name:"皮拉圖斯山",  picture: "pilatus")
                OtherPlacePicture(name:"少女峰",  picture: "jungfrau")
                OtherPlacePicture(name:"萊茵瀑布",  picture: "rheinfall")
            }
        }
    }
}


//  主頁
struct MainPage: View {
    var body: some View {
        ScrollView {
            VStack (alignment: .leading){
                Rectangle()
                    .frame(height: 200)
                    .opacity(0)
                
                VStack (alignment: .leading){
                    HStack {
                        Text("馬特洪峰：Blauherd")
                            .font(.title)
                            .fontWeight(.bold)
                            
                        
                        Spacer()
                        
                        Image(systemName: "heart")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 25, height: 25)
                            .foregroundStyle(.primary)
                            .padding(.trailing, 10)
                            .symbolEffect(.bounce)
                    }
                    .padding(.top, 5)
                    .padding(.bottom, 10)
                    
                    Text("這裡是人生必去的景點，從策馬特 (Zermatt) 搭纜車前往 Blauherd，再步行到施泰利湖 (Stellisee)，你可以欣賞到馬特洪峰最美的風景！")
                        .padding(.bottom, 10)
                    
                    Price()
                    WeatherForecast()
                    MatterhornLocation()
                    OtherPlaces()
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(15)
                .padding(.bottom, 40)
                .background(.background)
                .cornerRadius(30)
            }
        }
    }
}

//  按鈕
struct Buttons: View {
    var body: some View {
        VStack {
            HStack {
                Image(systemName: "arrow.backward")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 30, height: 30)
                    .foregroundStyle(.primary)
                    .padding(10)
                    .glassEffect(.clear)
                Spacer()
            }
            .padding(.leading, 15)
            
            Spacer()
            
            Text("[前往購票](https://www.matterhornparadise.ch/en/book/tickets/blauherd)")
                .font(.title)
                .fontWeight(.bold)
                .frame(width: 300)
                .padding(15)
                .glassEffect()
        }
        .padding(.top, 45)
        .padding(.bottom, 20)
        .ignoresSafeArea()
    }
}

//  顯示畫面
struct ContentView: View {
    var body: some View {
        ZStack {
            //  封面照
            VStack {
                Image(.matterhorn)
                    .resizable()
                    .scaledToFit()
                    .ignoresSafeArea()
                Spacer()
            }
            
            MainPage()
            Buttons()
        }
    }
}

#Preview {
    ContentView()
}
