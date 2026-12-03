//
//  NavigationHeaderView.swift
//  Khadda
//
//  Created by Jay Desai on 12/3/26.
//

import SwiftUI

// Principal Top Header with Status Dot & Car Driving Icon
struct NavigationHeaderView: ToolbarContent {
    @Binding var trackAndLocationManager: LocationAndMotionManager
    var isDrivingAndTracking: Bool
    
    var body: some ToolbarContent {
//        ToolbarItem(placement: .principal) {
//            HStack(spacing: 8) {
//                StatusDotView(isActive: isDrivingAndTracking)
//                
//                Image(systemName: "car.side.fill")
//                    .font(.title3)
//                    .foregroundColor(isDrivingAndTracking ? .primary : .gray)
//            }
//        }
        
        ToolbarItem(placement: .navigationBarTrailing) {
            NavigationLink(destination: TrackHistoryView(manager: trackAndLocationManager)) {
                Image(systemName: "clock.arrow.circlepath")
                    .font(.headline)
            }
        }
        
        // Manual Start Option Menu for non-car rides or testing
        ToolbarItem(placement: .navigationBarLeading) {
            Menu {
                Button(action: {
                    withAnimation {
                        if trackAndLocationManager.isTracking {
                            trackAndLocationManager.stopTracking()
                        } else {
                            trackAndLocationManager.startTracking(isManual: true)
                        }
                    }
                }) {
                    Label(
                        trackAndLocationManager.isTracking ? "Stop Tracking" : "Start Manual Trip",
                        systemImage: trackAndLocationManager.isTracking ? "stop.circle" : "record.circle"
                    )
                }
            } label: {
                Image(systemName: "ellipsis.circle")
                    .font(.headline)
            }
        }
    }
}


