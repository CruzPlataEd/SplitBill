//
//  AddFlashCardSheet.swift
//  StudyBody
//
//  Created by Eduardo Cruz on 07/02/26.
//

import SwiftUI

struct AddFlashCardSheet: View {
    
    @Environment(\.dismiss) private var dismiss
    var onSave: (FlashCard) -> Void
    @State private var question = ""
    @State private var answer = ""
    private var isValid: Bool{
        !question.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !answer.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    var body: some View {
        NavigationStack{
            Form{
                Section("Pregunta"){
                    TextField("Escribe la pregunta", text: $question)
                        .lineLimit(3...6)
                }
                Section("respuesta"){
                    TextField("Escribe la respuesta", text: $answer)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("Nueva Flash Card")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .cancellationAction){
                    Button("Cancelar"){
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction){
                    Button("Agregar"){
                        let card = FlashCard(question: question, answer: answer)
                        onSave(card)
                        dismiss()
                    }
                    .disabled(!isValid)
                }
            }
        }
    }
}

#Preview {
    AddFlashCardSheet(){ card in
        
    }
}
