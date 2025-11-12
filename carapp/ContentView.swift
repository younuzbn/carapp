//
//  ContentView.swift
//  carapp
//
//  Created by Muhammed Younus on 11/11/25.
//

// this is the branch of mahroof

import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = CarPlayerViewModel()
    
    var body: some View {
        if let currentCar = viewModel.currentCar {
            
            
            VStack {
                Text(currentCar.name)
                    .fontWeight(.bold)
                
                Image(currentCar.filename)
                    .resizable()
                    .scaledToFit()
                HStack{
                    Text("Model name :")
                    Text(currentCar.model)
                }
                HStack{
                    Text("Price : ₹")
                    Text("\(String(format: "%.2f", currentCar.price))")
                    Text("lakh")
                }
                HStack{
                    Text("Color :")
                    
                    Text(currentCar.color)
                }
                
                HStack{
                    Button {
                        viewModel.previous()
                    } label: {
                        Text("Previous")
                            .padding()
                            .frame(width: 100, height: 50)
                            .foregroundColor(Color.white)
                            .background(Color.blue)
                            .cornerRadius(15)
                        
                    }
                    Button {
                        viewModel.next()
                    } label: {
                        Text("Next")
                            .padding()
                            .frame(width: 100, height: 50)
                            .foregroundColor(Color.white)
                            .background(Color.blue)
                            .cornerRadius(15)
                    }
                    
                    
                }
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
