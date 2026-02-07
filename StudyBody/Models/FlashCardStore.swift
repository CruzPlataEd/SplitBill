//
//  FlashCardStore.swift
//  StudyBody
//
//  Created by Eduardo Cruz on 07/02/26.
//

import SwiftUI

@Observable
class FlashCardStore{
    var cards: [FlashCard] = []
    var currentIndex: Int = 0
    
    init(currentIndex: Int) {
        self.currentIndex = currentIndex
        self.cards = FlashCard.sampleCards
    }
    
    var currentCard: FlashCard? {
        guard currentIndex >= 0 && currentIndex < cards.count else {
            return nil
        }
        
        return cards[currentIndex]
    }
    
    var hasNextCard: Bool{
        currentIndex < cards.count - 1
    }
    
    var hasPreviousCard: Bool{
        currentIndex > 0
    }
    
    //MARK: - Action
    
    func nextCard(){
        if hasNextCard{
            currentIndex += 1
        }
    }
    
    func previousCrad(){
        if hasPreviousCard{
            currentIndex -= 1
        }
    }
    
    func addCard(_ card: FlashCard){
        cards.append(card)
    }
    
    func deleteCard(at index: Int){
        guard index >= 0 && index < cards.count else {
            return
        }
        cards.remove(at: index)
        if currentIndex >= cards.count{
            currentIndex = max(0, cards.count - 1)
        }
    }
}
