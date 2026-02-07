//
//  FlashCardView.swift
//  StudyBody
//
//  Created by Eduardo Cruz on 07/02/26.
//

import SwiftUI

struct FlashCardView: View {
    
    var store: FlashCardStore
    @State private var shouldShowAddFlashCardSheet = false
    
    var body: some View {
        NavigationStack{
            VStack{
                if let card = store.currentCard{
                    VStack{
                        Text(card.question)
                            .font(.title2)
                            .multilineTextAlignment(.center)
                            .padding()
                            
                    }
                    .frame(maxWidth: .infinity, minHeight: 300)
                    .background(Color.blue.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .padding()
                    
                    HStack{
                        Button(action: {
                            store.previousCrad()
                        }){
                            Image(systemName: "chevron.left")
                                .font(.title)
                        }
                        .disabled(!store.hasPreviousCard)
                        
                        Spacer()
                        
                        Button(action: {
                            store.nextCard()
                        }){
                            Image(systemName: "chevron.right")
                                .font(.title)
                        }
                        .disabled(!store.hasNextCard)
                    }
                    .padding(.horizontal, 40)
                    
                }else{
                    Text("No hay flash cards")
                }
                Spacer()
            }
            .sheet(isPresented: $shouldShowAddFlashCardSheet, content: {
                AddFlashCardSheet(onSave: { card in
                    store.addCard(card)
                })
            })
            .navigationTitle("Flash Cards")
            .toolbar{
                ToolbarItem(placement: .topBarTrailing) {
                    Button{
                        shouldShowAddFlashCardSheet = true
                    }label: {
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }
}

#Preview {
    FlashCardView(store: FlashCardStore(currentIndex: 0))
}
