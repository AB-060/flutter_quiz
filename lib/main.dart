import 'package:flutter/material.dart';
import 'question.dart';
void main() {
  runApp(
    ExmApp()
  );
}
class ExmApp extends StatelessWidget {
  const ExmApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.blue[100],
        appBar: AppBar(
          backgroundColor: Colors.blue,
          centerTitle: true,
          title: Text("Quiz",
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
            ),
          ),
        ),
        body:Padding(
          padding: const EdgeInsets.all(20.0),
          child: Exm(),
        ),
      ),
    );
  }
}
class Exm extends StatefulWidget {
  const Exm({super.key});

  @override
  State<Exm> createState() => _ExmState();
}

class _ExmState extends State<Exm> {
  int score=0;
  int quetionNum=0;
  void cheac(bool whatUser, bool i){
    setState(() {
      if(whatUser == i){
        print("oui");
        score++;
      } else {
        print("no");
        if (score > 0) {
          score--;
        }
      }

      if (quetionNum < quetion.length - 1) {
        quetionNum++;
      } else {
        quetionNum = 0;
      }
    });
  }
  List<Question> quetion=[
    Question(
        qestion:"lbume zwyn",
        image:"images/boume.jpg",
        vrai: true
    ),
    Question(
        qestion:"elme muvid",
        image:"images/elme.jpg",
        vrai: true
    ),
    Question(
        qestion:"les image ...",
        image:"images/Image.jpg",
        vrai: false
    ),
    Question(
        qestion:"Photo..?",
        image:"images/photo.jpg",
        vrai: true
    ),
    Question(
        qestion:"...?",
        image:"images/view.jpg",
        vrai: true
    )
  ];
  @override
  Widget build(BuildContext context) {
    double barValue = score / 10;
    if (barValue > 1.0) barValue = 1.0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 5,
            child:Column(
              children: [
                LinearProgressIndicator(
                  value: barValue,
                  backgroundColor: Colors.grey[300],
                  valueColor: AlwaysStoppedAnimation<Color>(
                    score >= 8 ? Colors.green :
                    score >= 5 ? Colors.orange :
                    Colors.red,
                  ),
                  minHeight: 10,
                ),
                Text(
                  'Score: $score',
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: Image.asset(
                    quetion[quetionNum].image,
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Text(quetion[quetionNum].qestion,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                  ),
                )
              ],
            ),
        ),
        Expanded(
            child:TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: Colors.black
                ),
                child: Text(
                    'Oui',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 27,
                  ),
                ),
                onPressed: (){
                  cheac(quetion[quetionNum].vrai, true);
                },
            ),
        ),
        SizedBox(
          height: 20,
        ),
        Expanded(
          child:TextButton(
            style: TextButton.styleFrom(
                backgroundColor: Colors.red[100]
            ),
            child: Text(
              'No',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 27,
              ),
            ),
            onPressed: (){
              cheac(quetion[quetionNum].vrai, false);
            },
          ),
        ),
        SizedBox(
          height: 20,
        )
      ],
    );
  }
}
