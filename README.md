# Peblo Story Buddy

## About Project

This project is made for Peblo Flutter Developer Internship Challenge.

The goal was to create a simple AI Story Buddy screen where a child can listen to a short story and then answer a quiz question based on that story.

I used Flutter because it allows building a mobile application using a single codebase and it is easy to create responsive UI and animations.

---

## Development Setup

First, I installed the required tools:

* Flutter SDK
* Android Studio
* Android SDK
* VS Code

After installation I verified the setup using:

flutter doctor

Then I created a new Flutter project and opened it in VS Code.

---

## Packages Used

### flutter_tts

Used for Text To Speech functionality.

This package reads the story aloud when the user presses the "Read Me A Story" button.

### confetti

Used to create a celebration animation when the child selects the correct answer.

---

## Project Flow

### Step 1

The user opens the application.

The screen shows:

* AI Buddy character
* Read Me A Story button

### Step 2

When the button is pressed:

* Story card becomes visible
* Text To Speech starts reading the story
* Loading indicator is shown while preparing the narration

### Step 3

After narration is completed:

* Story card is hidden
* Quiz section becomes visible

### Step 4

The child answers the quiz.

If the answer is wrong:

* A message is shown
* The child can try again

If the answer is correct:

* Confetti animation is displayed
* Success message is shown

---

## Story Used

Story text provided in the challenge:

"Once upon a time, a clever little robot named Pip lost his shiny blue gear in the Whispering Woods..."

---

## Quiz Implementation

The quiz is generated from a JSON style data structure.

Example:

```json
{
  "question": "What colour was Pip the Robot's lost gear?",
  "options": ["Red", "Green", "Blue", "Yellow"],
  "answer": "Blue"
}
```

The question and answer options are not hardcoded inside the UI.

The UI reads the data and creates the answer buttons dynamically.

Because of this, the same code can work with different questions and different numbers of options without changing the UI code.

---

## State Management

For this small challenge I used Flutter StatefulWidget and setState().

The following states are managed:

* Story visibility
* Quiz visibility
* Loading state
* Selected answer
* Correct answer state
* Error message state

---

## Error Handling

Basic error handling is included.

If Text To Speech fails for any reason:

* Error message is shown
* Application does not crash

This provides a better user experience.

---

## Performance Considerations

The application is intentionally lightweight.

Steps taken:

* Simple widget tree
* Minimal package usage
* No unnecessary rebuilds
* No heavy images or large assets
* Small memory footprint

This helps the application run smoothly on mid-range Android devices.

---

## Android Compatibility

The application was developed using Flutter and designed for Android devices.

The project uses:

* Flutter framework
* flutter_tts package
* confetti package

These packages support Android.

The application structure is lightweight and suitable for mid-range Android devices.

---

## Testing

Testing was performed during development.

Verified features:

* Application launches successfully
* Story narration starts when button is pressed
* Quiz appears after narration flow
* Correct answer detection works
* Wrong answer feedback works
* Confetti animation works
* Success message works
* Loading state works
* Error state works

---

## Challenges Faced

During development I faced a few issues:

* Flutter environment setup
* Android SDK configuration
* Package installation errors
* TTS callback behavior differences during testing

These issues were resolved by correcting the Flutter setup, fixing package configuration, and adjusting the application flow.

---

## AI Usage

I used AI tools for guidance during development, debugging, and understanding Flutter concepts.

AI suggestions were reviewed and modified before implementation.

One suggestion that was changed was the story completion flow during browser testing because browser behavior was different from mobile behavior.

The final implementation was adjusted according to project requirements.

---

## Conclusion

This project demonstrates:

* Flutter UI development
* Text To Speech integration
* Data-driven quiz rendering
* State management
* User feedback handling
* Basic animation
* Error handling

The application provides a simple and child-friendly learning experience that matches the objective of the Peblo Story Buddy challenge.
