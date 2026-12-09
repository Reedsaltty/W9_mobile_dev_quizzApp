import '../model/question.dart';
import '../model/quiz.dart';

class QuizService {
  late Quiz quiz;
  late List<String> playerAnswer = [];
  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
      id: 1,
    );
    Question q2 = const Question(
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
      id: 2,
    );
    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }

  void addAnswer(String pickedQuestion) {
    playerAnswer.add(pickedQuestion);
  }

  void resetAnswer() => playerAnswer.clear();
  List<String> get answer => List.unmodifiable(playerAnswer);
}
