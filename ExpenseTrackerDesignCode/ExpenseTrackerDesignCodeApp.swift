//
//  ExpenseTrackerDesignCodeApp.swift
//  ExpenseTrackerDesignCode
//
//  Created by Adil on 12/22/25.
//

import SwiftUI

@main
struct ExpenseTrackerDesignCodeApp: App {
    @StateObject var transactionListVM = TransactionListViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(transactionListVM)
        }
    }
}
