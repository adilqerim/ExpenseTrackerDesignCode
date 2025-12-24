//
//  RecentTransactionListView.swift
//  ExpenseTrackerDesignCode
//
//  Created by Adil on 12/22/25.
//

import SwiftUI

struct RecentTransactionListView: View {
    @EnvironmentObject var transactionsListVM: TransactionListViewModel
    
    var body: some View {
        VStack {
            HStack {
                //MARK: Header Title
                Text("Recent Transaction")
                    .bold()
                
                Spacer()
                
                //MARK: Header Link
                NavigationLink {
                    TransactionListView()
                } label: {
                    HStack(spacing: 4) {
                        Text("See All")
                        Image(systemName: "chevron.right")
                    }
                    .foregroundStyle(Color.text)
                }
            }
            .padding(.top)
            
            //MARK: Recent Transactions List
            ForEach(Array(transactionsListVM.transactions.prefix(5).enumerated()), id: \.element) { index, transaction in
                TransactionRowView(transaction: transaction)
                
                Divider()
                    .opacity(index == 4 ? 0 : 1)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: Color.primary.opacity(0.2), radius: 10, x: 0, y: 5)
    }
}

//#Preview {
//    static let transactionListVM: TransactionListViewModel = {
//        let transactionsListVM = transactionListVM.transactions()
//        transactionsListVM.transactions = transactionsListPreviewData
//    }
//    RecentTransactionListView()
//}

struct RecentTransactionList_Preview: PreviewProvider {
    static let transactionListVM: TransactionListViewModel = {
        let transactionsListVM = TransactionListViewModel()
        transactionsListVM.transactions = transcationListPreviewData
        return transactionsListVM
    }()
    
    static var previews: some View {
        RecentTransactionListView()
            .environmentObject(transactionListVM)
    }
}

struct RecentTransactionList_Preview2: PreviewProvider {
    static let transactionListVM: TransactionListViewModel = {
        let transactionsListVM = TransactionListViewModel()
        transactionsListVM.transactions = transcationListPreviewData 
        return transactionsListVM
    }()
    
    static var previews: some View {
        RecentTransactionListView()
            .environmentObject(transactionListVM)
            .preferredColorScheme(.dark)
    }
}
    
