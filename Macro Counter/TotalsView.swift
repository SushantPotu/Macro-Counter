//
//  TotalsView.swift
//  Macro Counter
//
//  Created by Sushant Potu on 8/24/25.
//


import SwiftUI

struct TotalsView: View {
    let totals: [String: Double]
    
    // FDA Daily Values (2,000 kcal diet)
    let recommended: [String: Double] = [
        "Calories": 2000,
        "Protein": 50,
        "Total Carbohydrate": 275,
        "Total Fat": 78,
        "Saturated Fat": 20,
        "Cholesterol": 300,
        "Sodium": 2300,
        "Dietary Fiber": 28,
        "Sugars": 50,          
        "Vitamin D": 20,    // mcg (800 IU)
        "Calcium": 1300,
        "Iron": 18,
        "Potassium": 4700,
        "Vitamin A": 900,   // mcg RAE
        "Vitamin C": 90
    ]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("Daily Macro Totals")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.top)
                
                // Progress bars for macros + nutrients
                ForEach(recommended.keys.sorted(), id: \.self) { key in
                    if let goal = recommended[key] {
                        let value = totals[key] ?? 0
                        VStack(alignment: .leading) {
                            HStack {
                                Text(key)
                                Spacer()
                                Text("\(String(format: "%.0f", value)) / \(String(format: "%.0f", goal))")
                            }
                            ProgressView(value: min(value, goal), total: goal)
                                .tint(colorForProgress(value: value, goal: goal))
                        }
                        .padding(.vertical, 4)
                    }
                }
                
                Divider().padding(.vertical)
                
                // All nutrients list
                VStack(alignment: .leading, spacing: 8) {
                    Text("All Nutrients")
                        .font(.headline)
                        .padding(.bottom, 4)
                    
                    ForEach(totals.keys.sorted(), id: \.self) { key in
                        HStack {
                            Text(key)
                            Spacer()
                            Text(String(format: "%.2f", totals[key] ?? 0))
                        }
                        .padding(.vertical, 2)
                    }
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 40)
        }
        .navigationTitle("Totals")
        .ignoresSafeArea(edges: .bottom)
    }
    
    // Simple color feedback based on percentage of daily value
    private func colorForProgress(value: Double, goal: Double) -> Color {
        let ratio = value / goal
        if (ratio <= 0.8 && ratio >= 0.6) || ratio >= 1.25 {
            return .orange
        } else if ratio > 0.8 && ratio < 1.25 {
            return .green
        } else {
            return .red
        }
    }
}
