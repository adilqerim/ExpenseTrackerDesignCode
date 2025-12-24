//
//  Extensions.swift
//  ExpenseTrackerDesignCode
//
//  Created by Adil on 12/22/25.
//

import Foundation
import SwiftUI

//extension Color {
//    static let myBackground = Color("Background")
//    static let myIcon = Color("Icon")
//    static let myText = Text("Text")
//    static let systemBackground = Color(uiColor: .systemBackground)
//}


extension DateFormatter {
    static let allNumbericUSA: DateFormatter  = {
        print("Initializing DateFormatter")
        let formatter = DateFormatter()
        formatter.dateFormat = "MM/dd/yyyy"
        
        return formatter
    }()
}

extension String {
    func dateParse() -> Date {
        guard let parsedDate = DateFormatter.allNumbericUSA.date(from: self) else { return Date() }
        
        return parsedDate
    }
}

extension Date: Strideable {
    func formatted() -> String {
        return self.formatted(.dateTime.year().month().day())
    }
}


extension Double {
    func roundedTo2Digits() -> Double {
        return (self * 100).rounded() / 100
    }
}
