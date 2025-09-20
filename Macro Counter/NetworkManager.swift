//
//  NetworkManager.swift
//  Macro Counter
//
//  Created by Sushant Potu on 8/24/25.
//

import Foundation
import SwiftSoup

struct Recipe: Identifiable, Hashable {
    let id: Int
    let name: String
}

class NetworkManager {
    static let shared = NetworkManager()
    private init() {}
    
    // Build menu URL based on date
    private func todayMenuURL() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        let dateString = formatter.string(from: Date())
        return "https://dining.unc.edu/locations/chase/?date=\(dateString)"
    }
    
    // Fetch nutrients for a given recipe ID
    func fetchRecipe(recipeID: Int, completion: @escaping (Nutrients) -> Void) {
        let urlStr = "https://dining.unc.edu/wp-content/themes/nmc_dining/ajax-content/recipe.php?recipe=\(recipeID)&hide_allergens=0"
        guard let url = URL(string: urlStr) else { return }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.setValue("XMLHttpRequest", forHTTPHeaderField: "X-Requested-With")
        request.setValue("Mozilla/5.0", forHTTPHeaderField: "User-Agent")
        
        URLSession.shared.dataTask(with: request) { data, _, error in
            guard let data = data, error == nil,
                  let jsonStr = String(data: data, encoding: .utf8) else { return }
            
            do {
                if let jsonData = jsonStr.data(using: .utf8),
                   let json = try JSONSerialization.jsonObject(with: jsonData) as? [String: Any],
                   let html = json["html"] as? String {
                    
                    let doc = try SwiftSoup.parse(html)
                    var nutrientsList: [Nutrient] = []
                    
                    let rows = try doc.select("table.nutrition-facts-table tr")
                    for row in rows {
                        let text = try row.text()
                        if text.isEmpty { continue }
                        
                        let parts = text.split(separator: " ")
                        if let idx = parts.firstIndex(where: { Double($0) != nil }) {
                            let name = parts[0..<idx].joined(separator: " ")
                            let valueText = parts[idx...].joined(separator: " ")
                            let (amount, unit) = parseAmountUnit(from: valueText)
                            nutrientsList.append(Nutrient(name: name, amount: amount, unit: unit))
                        }
                    }
                    
                    let nutrients = Nutrients(data: nutrientsList)
                    completion(nutrients)
                }
            } catch {
                print("Parsing error:", error)
            }
        }.resume()
    }
    
    // Fetch all recipes (IDs + names) from menu page
    func fetchAllRecipes(completion: @escaping ([Recipe]) -> Void) {
        let urlStr = todayMenuURL()
        guard let url = URL(string: urlStr) else {
            completion([])
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, _, error in
            guard let data = data, error == nil,
                  let html = String(data: data, encoding: .utf8) else {
                completion([])
                return
            }
            
            do {
                let doc = try SwiftSoup.parse(html)
                let links = try doc.select("a.show-nutrition[data-recipe]")
                var recipes: [Recipe] = []
                
                for link in links.array() {
                    if let idString = try? link.attr("data-recipe"),
                       let id = Int(idString) {
                        let name = try link.text().trimmingCharacters(in: .whitespacesAndNewlines)
                        recipes.append(Recipe(id: id, name: name))
                    }
                }
                
                completion(Array(Set(recipes)))
            } catch {
                print("Parsing error:", error)
                completion([])
            }
        }.resume()
    }
}
