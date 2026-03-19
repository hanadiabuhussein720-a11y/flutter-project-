import 'package:flutter/material.dart';
import '../data/quiz_data.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int index = 0;
  int score = 0;

  int? selectedAnswer;
  bool answerCorrect = false;
  bool showFeedback = false;

  void answer(int selected) {
    setState(() {
      selectedAnswer = selected;
      answerCorrect = selected == quizQuestions[index].correctIndex;
      showFeedback = true;
    });

    if (answerCorrect) score++;

    // تأخير قبل الانتقال للسؤال التالي
    Future.delayed(const Duration(milliseconds: 700), () {
      if (index < quizQuestions.length - 1) {
        setState(() {
          index++;
          selectedAnswer = null;
          showFeedback = false;
        });
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResultScreen(score: score),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final q = quizQuestions[index];

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/backgrounds/background2.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LinearProgressIndicator(
                value: (index + 1) / quizQuestions.length,
                backgroundColor: Colors.white54,
                color: Colors.blueAccent,
                minHeight: 8,
              ),
              const SizedBox(height: 24),
              Text(
                q.question,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 32),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(q.options.length, (i) {
                    bool isSelected = selectedAnswer == i;
                    Color buttonColor = Colors.blue;

                    if (showFeedback && isSelected) {
                      buttonColor = answerCorrect ? Colors.green : Colors.red;
                    }

                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: GestureDetector(
                        onTap: selectedAnswer == null ? () => answer(i) : null,
                        child: Transform.translate(
                          offset: (showFeedback && isSelected && !answerCorrect)
                              ? const Offset(-5, 0) // اهتزاز عند الخطأ
                              : Offset.zero,
                          child: Transform.scale(
                            scale: (showFeedback && isSelected && answerCorrect)
                                ? 1.1 // نبض عند الإجابة الصحيحة
                                : 1.0,
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              decoration: BoxDecoration(
                                color: buttonColor,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                q.options[i],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}