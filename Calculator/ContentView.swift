//
//  ContentView.swift
//  Calculator
//
//  Created by Noureddine Louafi on 20/10/2025.
//

import SwiftUI

struct ContentView: View {
    var contentVM: ContentVMProtocol = ContentVM()

    var body: some View {
        VStack {
            TextView(operationText: contentVM.operationText)
            if !contentVM.result.isEmpty {
                TextView(operationText: contentVM.result)
            }
            ForEach(contentVM.calculatorButtons, id: \.self) { row in
                HStack() {
                    ForEach(row, id: \.self) { button in
                        Spacer()
                        CalcButtonView(button: button) {
                            contentVM.buttonPressed(button: button)
                        }
                        Spacer()
                    }
                }
            }
        }
        .padding(.top, 100)
        .padding(.bottom)
        .padding(.horizontal)
        .background(Color.black)
        .clipShape(.rect(cornerRadius: 24))
        .padding(28)
    }
}

#Preview {
    ContentView()
}
