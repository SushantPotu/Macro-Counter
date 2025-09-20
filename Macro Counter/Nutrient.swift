//
//  Nutrient.swift
//  Macro Counter
//
//  Created by Sushant Potu on 8/24/25.
//


import Foundation

// Struct for individual nutrient
struct Nutrient {
    let name: String
    let amount: Double
    let unit: String
    
    // Format amount to 2 decimal places for precision
    var formattedAmount: String {
        String(format: "%.2f", amount)
    }
}

// Struct to hold all nutrients with dict for quick lookup
struct Nutrients {
    let data: [Nutrient]
    let dict: [String: Nutrient]
    
    init(data: [Nutrient]) {
        self.data = data
        
        var tempDict: [String: Nutrient] = [:]
        for nutrient in data {
            let key = nutrient.name.lowercased()
            if tempDict[key] == nil {
                tempDict[key] = nutrient
            }
        }
        self.dict = tempDict
    }
    
    subscript(name: String) -> Nutrient? {
        dict[name.lowercased()]
    }
}

// Helper to extract first number and unit from strings like 9g from "9 g 14%" or 270mg from "270 mg 11%"
func parseAmountUnit(from text: String) -> (Double, String) {
    let parts = text.split(separator: " ")
    for i in 0..<parts.count {
        if let value = Double(parts[i]) {
            let unit = i+1 < parts.count ? String(parts[i+1]) : ""
            return (value, unit)
        }
    }
    return (0, "")
}
