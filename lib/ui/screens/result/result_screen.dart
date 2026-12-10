import 'package:flutter/material.dart';
import 'package:w9_practice/model/question.dart';
import 'package:w9_practice/ui/screens/result/result_card.dart';

import '../../widgets/app_button.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.onReStartPressed,
    required this.answerList,
    required this.questionList,
  });

  final VoidCallback onReStartPressed;
  final List<String> answerList;
  final List<Question> questionList;
 
    int get score {
    int correctAnswerScore = 0;
    for (var i = 0; i < questionList.length; i++) {
      if (compare(i)) correctAnswerScore++;
    }
    return correctAnswerScore;
  } // To be replaced with actual score logic

  bool compare(int index) {
    return questionList[index].goodAnswer == answerList[index];
  }
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "You got $score on {$questionList} !",
            style: const TextStyle(fontSize: 25, color: Colors.white),
          ),
          SizedBox(
            height: 200,
            child: ListView.builder(
              itemBuilder: (context, i) {
                return ResultCard(
                  answerList: answerList,
                  questionList: questionList,
                  i: i,
                  compare:  compare,
                );
              },
              itemCount: answerList.length,
            ),
          ),
          const SizedBox(height: 30),

          AppButton(
            "Restart Quiz",
            onTap: onReStartPressed,
            icon: Icons.restart_alt,
          ),
        ],
      ),
    );
  }
}
