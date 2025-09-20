//
//  ContentView.swift
//  Macro Counter
//
//  Created by Sushant Potu on 8/24/25.
//

import SwiftUI

struct ContentView: View {
    @State private var totals: [String: Double] = [:]
    
    var body: some View {
        TabView {
            TrackerView(totals: $totals)
                .tabItem {
                    Label("Tracker", systemImage: "fork.knife")
                }
            
            TotalsView(totals: totals)
                .tabItem {
                    Label("Totals", systemImage: "chart.pie.fill")
                }
        }
    }
}
