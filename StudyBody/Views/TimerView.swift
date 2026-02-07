//
//  TimerView.swift
//  StudyBody
//
//  Created by Eduardo Cruz on 07/02/26.
//

import SwiftUI

struct TimerView: View {
    
    var timerManager: TimeManager
    
    var body: some View {
        NavigationStack{
            VStack(spacing: 40){
                ZStack{
                    CircularProgressView(progress: timerManager.progress, linearWidth: 20, trackColor: .gray.opacity(0.3), progressColor: timerManager.isRunning ? .green : .blue)
                        .frame(width: 200, height: 200)
                        .animation(.linear, value: timerManager.progress)
                    Text(timerManager.timeString)
                        .font(.system(size: 50, weight: .bold, design: .monospaced))
                }
                
                HStack(spacing: 30){
                    Button{
                        withAnimation(.spring(response: 0.3)){
                            if timerManager.isRunning {
                                timerManager.pause()
                            }else {
                                timerManager.start()
                            }
                        }
                    }label:{
                        Image(systemName: timerManager.isRunning ? "pause.fill" : "play.fill")
                            .font(.title)
                            .frame(width: 70, height: 70)
                            .background(timerManager.isRunning ? .orange : .green)
                            .foregroundStyle(Color.white)
                            .clipShape(Circle())
                            .scaleEffect(timerManager.isRunning ? 1.5 : 1.0)
                            .animation(.bouncy, value: timerManager.isRunning)
                    }
                    
                    Button{
                        timerManager.reset()
                    }label:{
                        Image(systemName: "arrow.counterclockwise")
                            .font(.title)
                            .frame(width: 70, height: 70)
                            .background(Color.red)
                            .foregroundStyle(Color.white)
                            .clipShape(Circle())
                    }
                }
            }
            .navigationTitle("Timer pomodoro")
            .padding()
        }
        
    }
}

#Preview {
    TimerView(timerManager: TimeManager())
}
