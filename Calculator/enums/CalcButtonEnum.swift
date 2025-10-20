//
//  CalcButtonEnum.swift
//  Calculator
//
//  Created by Noureddine Louafi on 20/10/2025.
//

import SwiftUI

enum CalcButtonEnum: String {
    case zero = "0"
    case one = "1"
    case two = "2"
    case three = "3"
    case four = "4"
    case five = "5"
    case six = "6"
    case seven = "7"
    case eight = "8"
    case nine = "9"
    case calc = ""
    case comma = ","
    case clear = "AC"
    case negative = "+/-"
    case modulo = "%"
    case devision = "/"
    case multiplication = "*"
    case substraction = "-"
    case addition = "+"
    case equal = "="

    
    var isOperation: Bool {
        return [.addition, .substraction, .multiplication, .devision, .modulo].contains(self)
    }
    
    var isNumber: Bool {
        return Int(rawValue) != nil
    }

    func buttonBackgroundColor() -> Color {
            if self == .modulo {
                return .gray
            }
            if self.isOperation || self == .equal {
                return .orange
            }
            return .gray
        }
}
