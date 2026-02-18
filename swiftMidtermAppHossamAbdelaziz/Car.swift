//
//  Car.swift
//  swiftMidtermAppHossamAbdelaziz
//
//  Created by Hossam Abdelaziz on 2026-02-18.
//

import Foundation


class Car : Vehicle {
    
    var numberOfSeats : Int
    
    init(id : Int , brand : String , dailyRate : Double , numbersOfSeats :Int){
        
        self.numberOfSeats = numbersOfSeats
        
        super.init(id: id , brand: brand , dailyRate : dailyRate)
    }
    
    override func calculateRentalCost(days: Int) -> Double {
        
        let baseCost = dailyRate * Double(days)
        
        if numberOfSeats <= 4 {
            return baseCost
        }else {
            return baseCost + 20.0
        }
    }
}
