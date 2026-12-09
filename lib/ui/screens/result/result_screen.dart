import 'package:flutter/material.dart';
import 'package:w9_practice/model/question.dart';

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
       if(compare(i)) correctAnswerScore++ ;
    }
    return correctAnswerScore;
  } // To be replaced with actual score logic

  bool compare(int index){
    return questionList[index].goodAnswer == answerList[index] ;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "You got $score !",
            style: const TextStyle(fontSize: 25, color: Colors.white),
          ),
          SizedBox(
            height: 200,
            child: ListView.builder(
              
              itemBuilder: (context, i) {
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: compare(i) ? Colors.green : Colors.red,
                      width: 2,
                    ),
                  ),
                  child: Row(
                    spacing: 10,
                    children: [
                      CircleAvatar(
                        radius: 15,
                        backgroundColor: compare(i) ? Colors.green : Colors.red,
                        child: Icon(
                          compare(i) ? Icons.check : Icons.close,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              questionList[i].title,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              compare(i)
                                  ? "Correct: \"${answerList[i]}\""
                                  : "You picked \"${answerList[i]}\", correct is \"${questionList[i].goodAnswer}\"",
                              style: TextStyle(
                                color: compare(i) ? Colors.green : Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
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
