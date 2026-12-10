import 'package:flutter/material.dart';
import 'package:w9_practice/model/question.dart';

class ResultCard extends StatelessWidget {
  final List<String> answerList;
  final List<Question> questionList;
  final int i;
  final Function compare;

  const new({
    super.key,
    required this.answerList,
    required this.questionList,
    required this.i,
    required this.compare,
  });

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: compare(i) ? Colors.blue : Colors.red,
          width: 2,
        ),
      ),
      child: Row(
        spacing: 10,
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor: compare(i) ? Colors.blue : Colors.red,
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
                // Text(
                //   compare(i)
                //       ? "Correct: \"${answerList[i]}\""
                //       : "You answer \"${answerList[i]}\", correct answer \"${questionList[i].goodAnswer}\"",
                //   style: TextStyle(
                //     color: compare(i) ? Colors.blue : Colors.red,
                //   ),
                // ),

                Text(
                  "Your answer \"${answerList[i]}\"",
                  style: TextStyle(
                    color: compare(i) ? Colors.blue : Colors.red,
                  ),
                ),
                if(!compare(i)) Text("correct answer \"${questionList[i].goodAnswer}\"")
              ],
            ),
          ),
        ],
      ),
    );
  }
}
