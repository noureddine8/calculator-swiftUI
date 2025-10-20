//
//  CalcButtonView.swift
//  Calculator
//
//  Created by Noureddine Louafi on 20/10/2025.
//

import SwiftUI

struct CalcButtonView: View {
    var button: CalcButtonEnum
    var action: () -> Void = { }
    
    var body: some View {
        Button(button.rawValue) {
            action()
        }
            .foregroundStyle(.white)
            .font(.system(size: 30, weight: .bold))
            .frame(width: 60, height: 60)
            .background(button.buttonBackgroundColor())
            .clipShape(.circle)
    }
}

#Preview {
    CalcButtonView(button: .clear)
}
