//
//  TextView.swift
//  Calculator
//
//  Created by Noureddine Louafi on 20/10/2025.
//

import SwiftUI

struct TextView: View {
    var operationText: String
    
    var body: some View {
        HStack {
            Spacer()
            Text(operationText)
                .font(.system(size: 60, weight: .regular))
                .foregroundColor(.white)
        }
        .padding(.horizontal)
    }
}
