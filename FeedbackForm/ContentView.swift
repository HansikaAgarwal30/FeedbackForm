//
//  ContentView.swift
//  FeedbackForm
//
//  Created by Hansika Agarwal on 14/10/25.
//

import SwiftUI

struct ContentView: View {
    @Environment(\.colorScheme) var colorScheme
    @State private var selectedRating: Int? = nil
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 4), count: 11)
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            // Heading
            Text("How are we doing?")
                .foregroundStyle(.app)
                .font(.title)
                .accessibilityAddTraits(.isHeader)
            
            // Question text
            Text("Out of 10, how likely are you to recommend Royal London to a friend or colleague? Please share your score below.")
                .padding(.bottom, 10)
                .accessibilityLabel("Question: Out of ten, how likely are you to recommend Royal London to a friend or colleague?")
            
            // Rating grid
            LazyVGrid(columns: columns, spacing: 4) {
                ForEach(0...10, id: \.self) { number in
                    Button(action: {
                        selectedRating = number
                        // Announce when a rating is selected
                        UIAccessibility.post(notification: .announcement,
                                             argument: "Selected rating \(number) out of 10")
                    }) {
                        Text("\(number)")
                            .font(.system(size: 16, weight: .bold))
                            .frame(maxWidth: .infinity, minHeight: 40)
                            .background(
                                selectedRating != nil && number <= selectedRating!
                                ? Color.app
                                : Color.box
                            )
                            .foregroundColor(
                                selectedRating != nil && number <= selectedRating!
                                ? (colorScheme == .dark ? Color.black : Color.white)
                                : Color.app
                            )
                            .overlay(
                                Rectangle()
                                    .stroke(Color.gray.opacity(0.5), lineWidth: 0)
                            )
                    }
                    // Accessibility details for each button
                    .accessibilityLabel("Rating \(number)")
                    .accessibilityValue(selectedRating == number ? "Selected" : "")
                    .accessibilityHint("Double-tap to set rating to \(number)")
                }
            }
            // Make the whole grid readable as one element too
            .accessibilityElement(children: .contain)
            .accessibilityLabel("Rating scale from zero to ten")
            .accessibilityValue(selectedRating != nil
                                ? "Current rating is \(selectedRating!) out of ten"
                                : "No rating selected")
            
            // Likely labels
            HStack {
                Text("Very Unlikely")
                    .font(.footnote)
                    .accessibilityLabel("Very unlikely rating indicator")
                Spacer()
                Text("Very Likely")
                    .font(.footnote)
                    .accessibilityLabel("Very likely rating indicator")
            }
            
            // Info text
            Text("Your score will be shared anonymously.")
                .padding(.top)
                .accessibilityHint("Your feedback is collected anonymously")
            
            // Submit button
            Button(action: {
                print("Successfully submitted feedback")
                selectedRating = nil
                UIAccessibility.post(notification: .announcement, argument: "Feedback submitted successfully")
            }) {
                Text("Submit Feedback")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity, minHeight: 44)
                    .background(Color.button)
                    .foregroundColor(.white)
                    .padding(.horizontal)
            }
            .accessibilityLabel("Submit Feedback")
            .accessibilityHint("Double-tap to submit your feedback")
            .accessibilityValue(selectedRating != nil ? "Selected rating \(selectedRating!)" : "No rating selected")
        }
        .padding(50)
    }
}

struct FeedbackForm_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
