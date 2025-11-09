import 'package:print_second_quiz/models/quiz_question_model.dart';

const questions = [
  QuizQuestionModel('What are the main buildings blocks of Flutter UIs', [
    'Widgets',
    'Components',
    'Blocks',
  ]),
  QuizQuestionModel('What\'s the purpose of a StatefulWidget?', [
    'Update UI as data changes',
    'Update data as UI changes',
    'Ignore data changes',
  ]),
  QuizQuestionModel(
    'Which widget should you try to use more often: StatelessWidget or StatefulWidget?',
    ['StatelessWidget', 'StatefulWidget', 'None of the above'],
  ),
  QuizQuestionModel('What happens if you change data in a StatelessWidget?', [
    'The UI is not updated',
    'The UI is updated',
    'The closest StatefulWidget is updated',
  ]),
  QuizQuestionModel('How should you update data inside of StatefulWidgets?', [
    'By calling setState()',
    'By calling updateData()',
    'By calling updateUI()',
  ]),
];
