//
//  Vehicle.swift
//  swiftMidtermAppHossamAbdelaziz
//
//  Created by Hossam Abdelaziz on 2026-02-18.
//

import Foundation


class Vehicle  {
    
    var id : Int
    
    var brand : String
    
    var dailyRate : Double
    
    init(id: Int, brand: String, dailyRate: Double) {
        
        self.id = id
        
        self.brand = brand
        
        self.dailyRate = dailyRate
    }
    
    func calculateRentalCost(days: Int) -> Double {
        
        return dailyRate * Double(days)
    }
}
