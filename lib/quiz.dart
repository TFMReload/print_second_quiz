import 'package:flutter/material.dart';
import 'package:print_second_quiz/screens/history_screen.dart';
import 'package:print_second_quiz/screens/start_screen.dart';
import 'package:print_second_quiz/data/questions.dart';
import 'package:print_second_quiz/screens/questions_screen.dart';
import 'package:print_second_quiz/screens/results_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  List<String> _selectedAnswers = [];
  var activescreen = 'start-screen';

  void restartQuiz() {
    setState(() {
      _selectedAnswers = [];
      activescreen = 'start-screen';
    });
  }

  void _switchScreen() {
    setState(() {
      activescreen = 'questions-screen';
    });
  }

  void _historyScreen() {
    setState(() {
      activescreen = 'history-screen';
    });
  }

  void chooseAnswer(String answer) async {
    _selectedAnswers.add(answer);

    if (_selectedAnswers.length == questions.length) {
      setState(() {
        activescreen = 'results-screen';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget = StartScreen(
      startQuiz: _switchScreen,
      historyScreen: _historyScreen,
    );

    if (activescreen == 'questions-screen') {
      screenWidget = QuestionsScreen(onSelectedAnswer: chooseAnswer);
    }

    if (activescreen == 'results-screen') {
      screenWidget = ResultsScreen(
        chosenAnswers: _selectedAnswers,
        onRestart: restartQuiz,
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.purple[900],
        body: Container(child: screenWidget),
      ),
    );
  }
}
