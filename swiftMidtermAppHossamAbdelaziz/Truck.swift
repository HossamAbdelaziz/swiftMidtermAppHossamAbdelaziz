//
//  Truck.swift
//  swiftMidtermAppHossamAbdelaziz
//
//  Created by Hossam Abdelaziz on 2026-02-18.
//

import Foundation


class Truck : Vehicle {
    
    var loadCapacity: Double
    
    init(id: Int, brand : String , dailyRate : Double , loadCapacity: Double) {
        
        self.loadCapacity = loadCapacity
        
        super.init(id: id , brand: brand , dailyRate: dailyRate)
    }
    
    override func calculateRentalCost(days: Int) -> Double {
        
        let baseCost =  dailyRate * Double(days)
        
        
        let capacityCost = loadCapacity * 20.0
        
        
        return baseCost + capacityCost
    }
    
}
