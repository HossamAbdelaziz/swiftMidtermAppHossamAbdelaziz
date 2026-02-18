//
//  main.swift
//  swiftMidtermAppHossamAbdelaziz
//
//  Created by Hossam Abdelaziz on 2026-02-18.
//

import Foundation

var vehicles : [Vehicle] = []



func printMenu() {
    print("""
    ===== Vehicle Rental System =====
    1. Add Vehicle
    2. Display All Vehicles
    3. Calculate Rental Cost
    4. Exit
    ================================
    """)
}


// string validator
func readNonEmptyString(prompt: String) -> String {
    while true {
        print(prompt, terminator: " ")

        if let line = readLine() {
            let trimmed = line.trimmingCharacters(in: .whitespacesAndNewlines)
            if trimmed.count > 0 {
                return trimmed
            }
        }

        print("Invalid input. Please enter a non-empty value.")
    }
}

// int validator
func readInt(prompt: String) -> Int {
    while true {
        print(prompt, terminator: " ")

        if let line = readLine() {
            let trimmed = line.trimmingCharacters(in: .whitespacesAndNewlines)

            if let value = Int(trimmed) {
                return value
            }
        }

        print("Invalid input. Please enter a whole number.")
    }
}

func realDouble(prompt : String ) -> Double{
    while true {
        print(prompt , terminator: " ")
    }
    if let line = readLine() {
        let trimmed = line.trimmingCharacters(in: .whitespacesAndNewlines)
        if let value = Double(trimmed) {
            return value
        }
    }
    print("Invalid input. Please enter a valid number.")
     
}

func readPostiveInt(prompt: String) -> Int {
    while true {
        let value = readInt(prompt: prompt)
        if value > 0 {
            return value
        }
        print("Value must be greater than 0.")
    }
}

func findVehicle(byId id: Int) -> Vehicle? {
    for v in vehicles{
        if v.id == id{
            return v
        }
    }
    return nil
}

func vehicleIDE

