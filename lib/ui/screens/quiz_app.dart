import 'package:flutter/material.dart';
import 'package:w9_practice/model/quiz.dart';
import 'package:w9_practice/ui/screens/questions/question_screen.dart';
import 'package:w9_practice/ui/screens/result/result_screen.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';

enum Screen { welcome, question, result }

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  Screen currentPage = Screen.welcome;
  int qIndex = 0;

  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      currentPage = Screen.question;
    });
  }

  void onAnswerSelected(String answer) {
    widget.quizService.addAnswer(answer);
    setState(() {
      if (qIndex + 1 == widget.quizService.quiz.questions.length) {
        currentPage = Screen.result;
      } else {
        qIndex++;
      }
    });
  }

  void onRestartPressed() {
    // todo: Navigate to the welcome screen
    widget.quizService.resetAnswer();
    setState(() {
      qIndex = 0;
      currentPage = Screen.welcome;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Center(
            // Temporary welcome screen !! To be updated
            child: switch (currentPage) {
              Screen.welcome => WelcomeScreen(
                title: widget.quizService.quiz.title,
                onStartPresssed: onStartPressed,
              ),
              Screen.question => QuestionScreen(
                onAnswerSelected: onAnswerSelected,
                question: widget.quizService.quiz.questions[qIndex],
              ),
          
              Screen.result => ResultScreen(
                onReStartPressed: onRestartPressed,
                answerList: widget.quizService.answer,
                questionList: widget.quizService.quiz.questions,
              ),
            },
          ),
        ),
      ),
    );
  }
}
