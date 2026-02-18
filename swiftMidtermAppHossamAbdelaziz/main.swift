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



func readDouble(prompt: String) -> Double {
    while true {
        print(prompt, terminator: " ")

        if let line = readLine() {
            let trimmed = line.trimmingCharacters(in: .whitespacesAndNewlines)

            if let value = Double(trimmed) {
                return value
            }
        }

        print("Invalid input. Please enter a number")
    }
}


//(daily rate validation).
func readPositiveDouble(prompt: String) -> Double {
    while true {
        let value = readDouble(prompt: prompt)

        if value > 0 {
            return value
        }

        print("Value must be greater than 0")
    }
}


// days valication
func readPositiveInt(prompt: String) -> Int {
    while true {
        let value = readInt(prompt: prompt)

        if value > 0 {
            return value
        }

        print("Value must be greater than 0.")
    }
}




func findVehicle(byId id: Int) -> Vehicle? {
    for v in vehicles {
        if v.id == id {
            return v
        }
    }
    return nil
}

// prevent duplicates
func vehicleIdExists(_ id: Int) -> Bool {
    return findVehicle(byId: id) != nil
}

// determine the type name for display (Car/Truck/Vehicle)
func getVehicleTypeName(_ vehicle: Vehicle) -> String {
    if vehicle is Car {
        return "Car"
    } else if vehicle is Truck {
        return "Truck"
    } else {
        return "Vehicle"
    }
}

/// will start the functions here for the menu
//
func addVehicleFlow() {
    print("Add Vehicle:")

    print("Select vehicle type:")
    print("1. Car")
    print("2. Truck")

    var typeChoice: Int = 0
    while true {
        typeChoice = readInt(prompt: "Enter your choice (1 or 2):")
        if typeChoice == 1 || typeChoice == 2 {
            break
        }
        print("Invalid choice. Please enter 1 for Car or 2 for Truck.")
    }

    let id = readInt(prompt: "Enter Vehicle ID:")

    if vehicleIdExists(id) {
        print("Error: A vehicle with this ID already exists.")
        return
    }

    let brand = readNonEmptyString(prompt: "Enter Brand:")
    let dailyRate = readPositiveDouble(prompt: "Enter Daily Rate (> 0):")

    // Create the correct subclass based on typeChoice
    if typeChoice == 1 {
        // Car needs numberOfSeats
        let seats = readPositiveInt(prompt: "Enter Number of Seats (> 0):")

        let car = Car(
            id: id,
            brand: brand,
            dailyRate: dailyRate,
            numbersOfSeats: seats
        )
        vehicles.append(car)

        print("Car added successfully!")

    } else {
        // Truck needs loadCapacity
        // The exam didn’t explicitly say > 0 for loadCapacity,
        // but we validate it as > 0 to keep data meaningful.
        let capacity = readPositiveDouble(prompt: "Enter Load Capacity (> 0):")

        let truck = Truck(id: id, brand: brand, dailyRate: dailyRate, loadCapacity: capacity)
        vehicles.append(truck)

        print("Truck added successfully!")
    }
}


// display all cars form the list
func displayAllVehiclesFlow() {
    print("Display All Vehicles:")

    if vehicles.count == 0 {
        print("No vehicles found.")
        return
    }

    // Print each vehicle's basic info: ID, Brand, Daily Rate, Type
    for v in vehicles {
        let typeName = getVehicleTypeName(v)
        print("ID:", v.id, "Brand:", v.brand, "Daily Rate:", v.dailyRate, "Type:", typeName)
    }
}

// calculate the rental price
func calculateRentalCostFlow() {
    print("Calculate Rental Cost:")

    if vehicles.count == 0 {
        print("No vehicles found. Please add a vehicle first.")
        return
    }

    let id = readInt(prompt: "Enter Vehicle ID:")
    let days = readPositiveInt(prompt: "Enter number of rental days (> 0):")

    // Find the vehicle
    let found = findVehicle(byId: id)

    if found == nil {
        print("Error: Vehicle ID not found.")
        return
    }

    if let vehicle = found {
        let cost = vehicle.calculateRentalCost(days: days)

        let costText = String(format: "%.2f", cost)

        print("Rental cost for vehicle \(vehicle.id) (\(getVehicleTypeName(vehicle))) for \(days) days: $\(costText)")
    }
}

// the meue loop

var running = true

while running {
    printMenu()

    let choice = readInt(prompt: "Enter your choice:")

    switch choice {
    case 1:
        addVehicleFlow()
    case 2:
        displayAllVehiclesFlow()
    case 3:
        calculateRentalCostFlow()
    case 4:
        print("Exiting the program. Goodbye!")
        running = false
    default:
        print("Invalid choice. Please enter a number from 1 to 4.")
    }

    print("")
}
