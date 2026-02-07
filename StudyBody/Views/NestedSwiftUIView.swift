//
//  NestedSwiftUIView.swift
//  StudyBody
//
//  Created by Eduardo Cruz on 07/02/26.
//

import SwiftUI

struct NestedSwiftUIView: View {
    var body: some View {
        VStack{
            Image(systemName: "swift")
                .font(.system(size: 40))
                .foregroundStyle(Color.orange)
            
            Text("Soy una vista de SwiftUI")
                .font(.headline)
                .foregroundStyle(Color.orange)
            
            Text("Dentro de UIKIT, dentrio de SwiftUI")
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.orange.opacity(0.1))
                .overlay(content: {
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.orange, lineWidth: 2)
                })
        )
    }
}

#Preview {
    NestedSwiftUIView()
}
