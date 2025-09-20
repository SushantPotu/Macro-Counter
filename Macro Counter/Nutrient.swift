import Foundation

// Struct for a single nutrient
struct Nutrient {
    let name: String
    let amount: Double
    let unit: String
    
    // Format amount to 2 decimal places
    var formattedAmount: String {
        String(format: "%.2f", amount)
    }
}

// Struct to hold all nutrients, with dictionary for quick lookup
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

// Helper: extract first number and unit from strings like "9 g 14%" or "270 mg 11%"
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
