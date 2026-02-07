//
//  AnimatedCounter.swift
//  StudyBody
//
//  Created by Eduardo Cruz on 07/02/26.
//

import SwiftUI

struct AnimatedCounter: View, Animatable {
    
    var value: Double
    var animatableData: Double {
        get { value }
        set {
            value = newValue
        }
    }
    
    var body: some View{
        Text("\(Int(value))%")
            .font(.system(size: 40, weight: .bold, design: .monospaced))
    }
}


#Preview {
    @Previewable @State var percentage = 0.0
    
    VStack(spacing: 30){
        AnimatedCounter(value: percentage)
        Button("75%"){
            withAnimation(.easeInOut(duration: 1.5)){
                percentage = 75
            }
        }
        Button("0%"){
            percentage = 0
        }
    }
}
