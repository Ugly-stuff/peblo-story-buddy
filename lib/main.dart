import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:confetti/confetti.dart';

void main() {
  runApp(const PebloApp());
}

class PebloApp extends StatelessWidget {
  const PebloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const StoryScreen(),
    );
  }
}

class StoryScreen extends StatefulWidget {
  const StoryScreen({super.key});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> {
  final FlutterTts tts = FlutterTts();

  late ConfettiController confettiController;

  bool showQuiz = false;
  bool showStory = false;
  bool isLoading = false;
  bool? isCorrect;

  String? selectedAnswer;
  String? errorMessage;

  final String story =
      "Once upon a time, a clever little robot named Pip lost his shiny blue gear in the Whispering Woods...";

  final Map<String, dynamic> quiz = {
    "question": "What colour was Pip the Robot's lost gear?",
    "options": ["Red", "Green", "Blue", "Yellow"],
    "answer": "Blue",
  };

  @override
  void initState() {
    super.initState();

    confettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );
    
    tts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          showStory = false;
          showQuiz = true;
        });
      }
    });
    
    tts.setStartHandler(() {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  void dispose() {
    tts.stop();
    confettiController.dispose();
    super.dispose();
  }

  Future<void> playStory() async {
    setState(() {
      isLoading = true;
      showStory = true;
      showQuiz = false;
      selectedAnswer = null;
      isCorrect = null;
      errorMessage = null;
    });

    try {
      await tts.speak(story);
    } catch (e) {
      setState(() {
        errorMessage = "Failed to play story";
      });
    }
  }


  void checkAnswer(String option) {
    setState(() {
      selectedAnswer = option;
      isCorrect = option == quiz["answer"];
    });

    if (option == quiz["answer"]) {
      confettiController.play();
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Oops! That's not correct. Try again!")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4D6),
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text("Peblo Story Buddy"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: ConfettiWidget(
                  confettiController: confettiController,
                  blastDirectionality: BlastDirectionality.explosive,
                ),
              ),

              const SizedBox(height: 20),

              const CircleAvatar(
                radius: 65,
                child: Icon(Icons.smart_toy, size: 65),
              ),

              const SizedBox(height: 20),

              if (showStory)
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(story, style: const TextStyle(fontSize: 18)),
                  ),
                ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: playStory,
                child: const Text("Read Me A Story"),
              ),

              if (isLoading)
                const Padding(
                  padding: EdgeInsets.all(12),
                  child: CircularProgressIndicator(),
                ),

              if (errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    errorMessage!,
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

              const SizedBox(height: 20),

              if (showQuiz)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Text(
                          quiz["question"],
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        ...quiz["options"].map<Widget>((option) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: ElevatedButton(
                              onPressed: () => checkAnswer(option),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: selectedAnswer == option
                                    ? ((option == quiz["answer"])
                                          ? Colors.green
                                          : Colors.red)
                                    : null,
                              ),
                              child: Text(option),
                            ),
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                ),

              if (isCorrect == true)
                const Padding(
                  padding: EdgeInsets.only(top: 20),
                  child: Text(
                    "🎉 Great Job! Pip found his blue gear!",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
