//
//  ContentView.swift
//  ExpenseTrackerDesignCode
//
//  Created by Adil on 12/22/25.
//

import SwiftUI
import SwiftUICharts

struct ContentView: View {
    @EnvironmentObject var transactionsListVM: TransactionListViewModel
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    //MARK: Title
                    Text("Overview")
                        .font(.title2)
                        .bold()
                    
                    //MARK: Chart
                    let data = transactionsListVM.accumulateTransactions()
                    
                    if !data.isEmpty {
                        let totalExpenses = data.last?.1 ?? 0
                        CardView {
                            VStack(alignment: .leading) {
                                ChartLabel(totalExpenses.formatted(.currency(code: "USD")), type: .title, format: "$%.02f")
                                    .background(Color(.systemBackground))
                                
                                LineChart()
                            }
                            .background(Color(.systemBackground))
                        }
                        .data(data)
                        .chartStyle(ChartStyle(backgroundColor: Color(.systemBackground), foregroundColor: ColorGradient(Color.icon.opacity(0.4), Color.icon)))
                        .frame(height: 300)
                    }
                    // MARK: Transaction List
                    RecentTransactionListView()
                }
                .padding()
                .frame(maxWidth: .infinity)
            }
            .background(Color.background)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                //MARK: Notification Icon
                ToolbarItem {
                    Image(systemName: "bell.badge")
                        .symbolRenderingMode(.palette)
                        .foregroundStyle(Color.icon, .primary)
                }
                
            }
        }
        .navigationViewStyle(.stack)
        .accentColor(.primary)
    }
}

//#Preview("Light Mode") {
//    ContentView()
//        .preferredColorScheme(.light)
//}
//
//#Preview("Dark Mode") {
//    ContentView()
//        .preferredColorScheme(.dark)
//}
