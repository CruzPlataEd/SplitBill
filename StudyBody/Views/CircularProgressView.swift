//
//  CircularProgressView.swift
//  StudyBody
//
//  Created by Eduardo Cruz on 07/02/26.
//

import SwiftUI

struct CircularProgressView: View{
    var progress: Double
    var linearWidth: CGFloat = 20
    var trackColor: Color = .gray.opacity(0.3)
    var progressColor: Color = .blue
    
    var body: some View{
        ZStack{
            Circle()
                .stroke(trackColor, lineWidth: linearWidth)
            Circle()
                .trim(from: 0, to: progress)
                .stroke(progressColor, style: StrokeStyle(lineWidth: linearWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                
        }
    }
}

#Preview {
    @Previewable @State var progress: Double = 0.0
    VStack{
        CircularProgressView(progress: progress,
                             progressColor: .green)
        .animation(.linear, value: progress)
        Button("Increase progress"){
            progress += 0.1
        }
    }
    .padding()
}
