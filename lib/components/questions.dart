import 'package:flutter/material.dart';
import 'package:pascual_assignment_3/data/questions_list.dart';

class Questions extends StatefulWidget {
  Questions({super.key});

  @override
  State<Questions> createState() => _QuestionsState();
}

class _QuestionsState extends State<Questions> {
  final question_list = QUESTIONS_LIST;
  final answer_list = ANSWERS_LIST;
  final choice_list = CHOICE_LIST;
  int questionIndex = 0;
  int score = 0;
  bool isFinished = false;
  void replay() {
    setState(() {
      questionIndex = 0;
      score = 0;
      isFinished = false;
    });
  }

//dito nakalagay si checkAnswer()
  void checkAnswer(String userAnswer) {
    String correctAnswer = ANSWERS_LIST[questionIndex];

    if (userAnswer == correctAnswer) {
      score++;
    }

    setState(() {
      if (questionIndex < question_list.length - 1) {
        questionIndex++;
      } else {
        isFinished = true;
      }
    });
  }

  //dito nakalagay si Widget showQuestion()
  Widget showQuestion() {
    List<String> choices = CHOICE_LIST[questionIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          question_list[questionIndex],
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w200,
          ),
        ),
        const SizedBox(
          height: 12,
        ),
        for (String choice in choices)
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ElevatedButton(
                onPressed: () => checkAnswer(choice),
                child: Text(choice),
              ),
              SizedBox(
                height: 8, // Adjust the height to add space between choices
              ),
            ],
          ),
      ],
    );
  }

  Widget showScore() {
    String message;

    if (score >= 9) {
      message = 'Perfect';
    } else if (score >= 6) {
      message = 'That\'s good';
    } else {
      message = 'You failed';
    }
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            message,
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(
            height: 18,
          ),
          Text(
            '$score/${question_list.length}',
            style: TextStyle(
              fontSize: 56,
              fontWeight: FontWeight.w700,
              color: score >= 9 ? Colors.green : Colors.orange,
            ),
          ),
          SizedBox(
            height: 24,
          ),
          IconButton(
            icon: Icon(Icons.replay),
            onPressed: replay,
            iconSize: 48,
          ),
        ],
      ),
    );
  }

//dito yung pinakababang @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Quiz App'),
        // You can customize the AppBar further if needed
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 36,
          ),
          child: isFinished ? showScore() : showQuestion(),
        ),
      ),
    );
  }
}
