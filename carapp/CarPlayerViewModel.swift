import Foundation
import SwiftUI
internal import Combine

class CarPlayerViewModel: ObservableObject{
    
    @Published var cars: [Car] = [
        Car(name: "Ford Mustang GT ", filename: "fordmustanggt", model: "Ford Mustang GT", price: 74.61, color: "red"),
        Car(name: "Honda Civic", filename: "hondacivic", model: "Honda Civic", price: 16.23, color: "Grey"),
        Car(name: "Tesla Model 3", filename: "teslamodel3", model: "Tesla Model 3", price: 55.55, color: "White"),
        Car(name: "Toyorta Corolla", filename: "toyotacorolla", model: "Toyota Corolla", price: 16.46, color: "White"),
        Car(name: "BMW", filename: "bmw", model: "BMW", price: 12.56, color: "White")
    ]
    
    @Published var currentCarIndex: Int = 0
    
    var currentCar: Car? {
        guard cars.indices.contains(currentCarIndex) else { return nil }
        return cars[currentCarIndex]
    }
    
    func next(){
        if currentCarIndex < cars.count - 1 {
            currentCarIndex += 1
        }
        else{
            currentCarIndex = 0
        }
    }
    
    func previous(){
        if currentCarIndex > 0{
            currentCarIndex -= 1
        }
        else{
            currentCarIndex = cars.count - 1
        }
    }
    
    
    
}
