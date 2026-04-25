//
//  SplashScreen.swift
//  calculator
//
//  Created by Yogesh Yadav on 25/04/26.
//

import SwiftUI

struct SplashScreen: View {
    
    @State var opacity = 0.4
    @State var size = 0.7
    @State var isActive = false
    
    var body: some View {
        if(isActive){
            ContentView()
        }
        else{
            ZStack{
                LinearGradient(
                    colors: [
                        Color.purple,
                        Color.blue,
                        Color.pink
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                VStack{
                    Text("Calculator App")
                        .font(.system(size: 40))
                        .fontWeight(.black)
                        .foregroundColor(.yellow)
                    
                    Text("Made By Zukileshwari (Srija)")
                        .font(.system(size:20))
                        .fontWeight(.black)
                        .foregroundColor(.yellow)
                }
                .scaleEffect(size)
                .opacity(opacity)
                .onAppear{
                    withAnimation(.easeIn(duration: 1.0)){
                        size = 1.1
                        opacity = 1
                    }
                    
                    DispatchQueue.main.asyncAfter(deadline: .now()+2){
                        withAnimation{
                            isActive = true
                        }
                    }
                }
            }
            .ignoresSafeArea()
        }
    }
}

#Preview {
    SplashScreen()
}
