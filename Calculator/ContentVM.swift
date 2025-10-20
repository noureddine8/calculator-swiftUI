//
//  ContentVM.swift
//  Calculator
//
//  Created by Noureddine Louafi on 20/10/2025.
//

import Foundation

protocol ContentVMProtocol {
    var calculatorButtons: [[CalcButtonEnum]] { get }

    var result: String { get set }
    var numbers: [String] { get }
    var operations: [String] { get }
    var operationText: String { get }

    func buttonPressed(button: CalcButtonEnum)
}

@Observable
class ContentVM: ContentVMProtocol {

    var calculatorButtons: [[CalcButtonEnum]] = [
        [.clear, .negative, .modulo, .devision],
        [.seven, .eight, .nine, .multiplication],
        [.four, .five, .six, .substraction],
        [.one, .two, .three, .addition],
        [.calc, .zero, .comma, .equal],
    ]

    var result: String = ""
    var numbers: [String] = ["0"]
    var operations: [String] = []
    
    var operationText: String {
        var operationText = numbers.first ?? "0"
        for (index, operation) in operations.enumerated() {
            operationText.append(operation)
            if numbers.count > index + 1 {
                operationText.append(numbers[index + 1])
            }
        }
        return operationText
    }

    func buttonPressed(button: CalcButtonEnum) {
        result = ""
        if button.isNumber {
            if numbers.count != operations.count {
                var lastNumber = numbers.last ?? "0"
                if lastNumber == "0" {
                    numbers[numbers.count - 1] = button.rawValue
                } else {
                    lastNumber.append(button.rawValue)
                    numbers[numbers.count - 1] = lastNumber
                }
            } else {
                numbers.append(button.rawValue)
            }
        } else if button.isOperation {
            if numbers.count == operations.count {
                operations[operations.count - 1] = button.rawValue
            } else {
                operations.append(button.rawValue)
            }
        } else if button == .clear {
            clearState()
        } else if button == .equal {
            if operations.count != numbers.count {
                result = performCalculation()
            }
        } else if button == .negative {
            let negativeNumber = -(Int(numbers[numbers.count - 1]) ?? 0)
            numbers[numbers.count - 1] = "\(negativeNumber)"
        }
    }

    private func performCalculation() -> String {
        var count = 0
        var firstNumber: String = numbers[count]
        var secondNUmber: String = numbers[count + 1]
        var operation : String = operations[count]
        var result: Int = 1
        
        while count < (operations.count) {
            result = caluculate(firstNumber: firstNumber, secondNumber: secondNUmber, operation: operation)
            count += 1
            firstNumber = "\(result)"
            if numbers.count > count + 1 {
                secondNUmber = numbers[count + 1]
            }
            if operations.count > count {
                operation = operations[count]
            }
        }
        
        return "\(result)"
    }
    
    private func caluculate(firstNumber: String, secondNumber: String, operation: String) -> Int {
        let firstNumber = Int(firstNumber) ?? 0
        let secondNumber = Int(secondNumber) ?? 0
        
        switch operation {
        case CalcButtonEnum.addition.rawValue:
            let result = firstNumber + secondNumber
            return result
            
        case CalcButtonEnum.substraction.rawValue:
            let result = firstNumber - secondNumber
            return result
            
        case CalcButtonEnum.multiplication.rawValue:
            let result = firstNumber * secondNumber
            return result
        
        case CalcButtonEnum.devision.rawValue:
            if secondNumber == .zero { return 0 }
            let result = firstNumber / secondNumber
            return result
            
        case CalcButtonEnum.modulo.rawValue:
            if secondNumber == .zero { return 0 }
            let result = firstNumber % secondNumber
            return result
            
        default:
            break
        }
        return 0
    }

    private func clearState() {
        numbers = ["0"]
        operations.removeAll()
        result = ""
    }

}
