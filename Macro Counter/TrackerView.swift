//
//  TrackerView.swift
//  Macro Counter
//
//  Created by Sushant Potu on 8/24/25.
//

import SwiftUI

struct TrackerView: View {
    @Binding var totals: [String: Double]   // Daily totals of all nutrients
    
    @State private var recipes: [Recipe] = []
    @State private var selectedRecipe: Recipe? = nil
    @State private var nutrients: Nutrients = Nutrients(data: [])
    @State private var isLoading = false // State to control the loading screen
    
    var body: some View {
        NavigationView {
            ZStack {
                // Main Content
                VStack(spacing: 20) {
                    Picker("Select Recipe", selection: $selectedRecipe) {
                        ForEach(recipes) { recipe in
                            Text(recipe.name).tag(Optional(recipe))
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                    .padding()
                    
                    // Full nutrient breakdown
                    List {
                        Section(header: Text("Nutrients")) {
                            ForEach(nutrients.data, id: \.name) { nutrient in
                                HStack {
                                    Text(nutrient.name)
                                    Spacer()
                                    Text("\(nutrient.formattedAmount) \(nutrient.unit)")
                                }
                            }
                        }
                    }
                    
                    Button(action: addToTracker) {
                        Text("Add to Daily Tracker")
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                }
                
                // Loading Screen Overlay
                if isLoading {
                    Color.black.opacity(0.4).edgesIgnoringSafeArea(.all)
                    ProgressView("Loading...")
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        .padding()
                        .background(Color.black.opacity(0.6))
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
            }
            .navigationTitle("Macro Tracker")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                // Only call this if recipes haven't been loaded yet
                if recipes.isEmpty {
                    loadInitialData()
                }
            }
            .onChange(of: selectedRecipe) { newRecipe in
                if let recipe = newRecipe {
                    loadNutrients(for: recipe.id)
                }
            }
        }
    }
    
    // UPDATED FUNCTION
    private func loadInitialData() {
        isLoading = true // Start the initial loading process
        NetworkManager.shared.fetchAllRecipes { fetched in
            DispatchQueue.main.async {
                self.recipes = fetched.sorted(by: { $0.name < $1.name })
                
                // --- KEY CHANGE ---
                // Stop the main loading indicator now that the picker is ready.
                self.isLoading = false
                
                // Set the selected recipe. This will automatically trigger
                // the .onChange modifier, which calls loadNutrients().
                if let first = recipes.first {
                    self.selectedRecipe = first
                }
            }
        }
    }
    
    private func loadNutrients(for recipeID: Int) {
        isLoading = true // Show loading screen when fetching new nutrients
        NetworkManager.shared.fetchRecipe(recipeID: recipeID) { fetchedNutrients in
            DispatchQueue.main.async {
                self.nutrients = fetchedNutrients
                isLoading = false // Stop loading once nutrients are fetched
            }
        }
    }
    
    private func addToTracker() {
        for nutrient in nutrients.data {
            totals[nutrient.name, default: 0] += nutrient.amount
        }
    }
}