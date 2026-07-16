import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MathChallengeApp());
}

enum Difficulty {
  easy,
  normal,
  hard,
  extreme,
}

class MathChallengeApp extends StatelessWidget {
  const MathChallengeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Math Challenge",
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final Map<Difficulty,int> bestScore = {};
  final Map<Difficulty,double> fastestTime = {};

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {

    final prefs = await SharedPreferences.getInstance();

    for (var d in Difficulty.values) {

      bestScore[d] =
          prefs.getInt("${d.name}_score") ?? 0;

      fastestTime[d] =
          prefs.getDouble("${d.name}_time") ?? 9999;

    }

    setState(() {});
  }

  Widget difficultyButton(
      String text,
      Difficulty difficulty,
      Color color,
      ) {

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SizedBox(
        width: double.infinity,
        height: 60,
        child: ElevatedButton(

          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),

          onPressed: () {

            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => GamePage(
                  difficulty: difficulty,
                ),
              ),
            ).then((value) {
              loadData();
            });

          },

          child: Text(
            text,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget leaderboardCard(
      Difficulty difficulty,
      Color color,
      ) {

    return Card(

      child: ListTile(

        leading: CircleAvatar(
          backgroundColor: color,
          child: Text(
            difficulty.name[0].toUpperCase(),
          ),
        ),

        title: Text(
          difficulty.name.toUpperCase(),
        ),

        subtitle: Text(
          "Best Score : ${bestScore[difficulty]}\n"
              "Fastest : ${fastestTime[difficulty] == 9999 ? "-" : fastestTime[difficulty]!.toStringAsFixed(2)} sec",
        ),

      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(

        decoration: const BoxDecoration(

          gradient: LinearGradient(

            colors: [

              Color(0xff6C63FF),

              Color(0xff4E54C8),

            ],

            begin: Alignment.topLeft,

            end: Alignment.bottomRight,

          ),

        ),

        child: SafeArea(

          child: Padding(

            padding: const EdgeInsets.all(20),

            child: Column(

              children: [

                const SizedBox(height: 20),

                Hero(
                  tag: "mathLogo",
                  child: const Icon(
                    Icons.calculate,
                    color: Colors.white,
                    size: 90,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Math Challenge",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 30),

                difficultyButton(
                  "Easy",
                  Difficulty.easy,
                  Colors.green,
                ),

                difficultyButton(
                  "Normal",
                  Difficulty.normal,
                  Colors.blue,
                ),

                difficultyButton(
                  "Hard",
                  Difficulty.hard,
                  Colors.orange,
                ),

                difficultyButton(
                  "Extreme",
                  Difficulty.extreme,
                  Colors.red,
                ),

                const SizedBox(height: 25),

                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Leaderboard",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Expanded(
                  child: ListView(
                    children: [

                      leaderboardCard(
                        Difficulty.easy,
                        Colors.green,
                      ),

                      leaderboardCard(
                        Difficulty.normal,
                        Colors.blue,
                      ),

                      leaderboardCard(
                        Difficulty.hard,
                        Colors.orange,
                      ),

                      leaderboardCard(
                        Difficulty.extreme,
                        Colors.red,
                      ),

                    ],
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}


class GamePage extends StatefulWidget {
  final Difficulty difficulty;

  const GamePage({
    super.key,
    required this.difficulty,
  });

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {

  final TextEditingController controller = TextEditingController();

  final Random random = Random();

  late Timer timer;

  int seconds = 0;

  int score = 0;

  String question = "";

  int answer = 0;

  DateTime? startTime;

  int lives = 3;
  int streak = 0;
  int totalQuestions = 0;
  int correctQuestions = 0;

  double get accuracy {
    if (totalQuestions == 0) return 0;
    return (correctQuestions / totalQuestions) * 100;
  }

  Color difficultyColor() {
    switch (widget.difficulty) {
      case Difficulty.easy:
        return Colors.green;

      case Difficulty.normal:
        return Colors.blue;

      case Difficulty.hard:
        return Colors.orange;

      case Difficulty.extreme:
        return Colors.red;
    }
  }

  @override
  void initState() {
    super.initState();

    generateQuestion();

    timer = Timer.periodic(
      const Duration(seconds: 1),
          (_) {
        setState(() {
          seconds++;
        });
      },
    );
  }

  @override
  void dispose() {
    timer.cancel();
    controller.dispose();
    super.dispose();
  }

  void generateQuestion() {

    int max;

    List<String> operators;

    switch(widget.difficulty){

      case Difficulty.easy:
        max = 20;
        operators = ["+","-"];
        break;

      case Difficulty.normal:
        max = 100;
        operators = ["+","-","×"];
        break;

      case Difficulty.hard:
        max = 500;
        operators = ["+","-","×","÷"];
        break;

      case Difficulty.extreme:
        max = 9999;
        operators = ["+","-","×","÷"];
        break;
    }

    int a = random.nextInt(max)+1;
    int b = random.nextInt(max)+1;

    String op = operators[random.nextInt(operators.length)];

    if(op=="÷"){

      b = random.nextInt(20)+1;

      answer = random.nextInt(max)+1;

      a = answer*b;

      question="$a ÷ $b";

    }

    else if(op=="+"){

      answer=a+b;

      question="$a + $b";

    }

    else if(op=="-"){

      answer=a-b;

      question="$a - $b";

    }

    else{

      answer=a*b;

      question="$a × $b";

    }

    startTime=DateTime.now();

    controller.clear();

    setState(() {});
  }

  Future<void> submit() async {

    if (controller.text.trim().isEmpty) return;

    int? user = int.tryParse(controller.text);

    totalQuestions++;

    if (user == answer) {


      correctQuestions++;
      streak++;

      if(streak==5){

        ScaffoldMessenger.of(context).showSnackBar(

          const SnackBar(

            backgroundColor: Colors.orange,

            content: Text(
                "🔥 5 Combo!"
            ),

          ),

        );

      }

      score += streak >= 5 ? 2 : 1;


      double solveTime = DateTime.now()
          .difference(startTime!)
          .inMilliseconds /
          1000;

      final prefs = await SharedPreferences.getInstance();

      String scoreKey = "${widget.difficulty.name}_score";
      String timeKey = "${widget.difficulty.name}_time";

      int best = prefs.getInt(scoreKey) ?? 0;
      double fastest = prefs.getDouble(timeKey) ?? 9999;

      bool newRecord = false;

      if (score > best) {
        prefs.setInt(scoreKey, score);
      }

      if (solveTime < fastest) {
        prefs.setDouble(timeKey, solveTime);
        newRecord = true;
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green,
          duration: const Duration(milliseconds: 800),
          content: Text(
            newRecord
                ? "🎉 Correct! New Fastest Time!"
                : "✅ Correct!",
          ),
        ),
      );

      generateQuestion();

    } else {

      streak = 0;
      lives--;

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(
            "❌ Wrong! Answer was $answer",
          ),
        ),
      );

      if (lives <= 0) {

        gameOver();

      } else {

        generateQuestion();

      }

    }

  }

  void gameOver() {

    timer.cancel();

    showDialog(

      context: context,

      barrierDismissible: false,

      builder: (_) {

        return AlertDialog(
          title: const Text(
            "🎉 Nice Try!",
            textAlign: TextAlign.center,
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text("Home"),
            ),

            ElevatedButton(
              onPressed: () {

                Navigator.pop(context);

                setState(() {

                  lives = 3;
                  streak = 0;
                  score = 0;
                  seconds = 0;
                  totalQuestions = 0;
                  correctQuestions = 0;

                });

                timer = Timer.periodic(
                  const Duration(seconds: 1),
                      (_) {
                    setState(() {
                      seconds++;
                    });
                  },
                );

                generateQuestion();

              },
              child: const Text("Play Again"),
            ),

          ],

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              const Icon(
                Icons.emoji_events,
                color: Colors.amber,
                size: 80,
              ),

              const SizedBox(height: 20),

              Text(
                "Score : $score",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "Accuracy : ${accuracy.toStringAsFixed(1)}%",
              ),

              Text(
                "Time : ${seconds}s",
              ),

              Text(
                "Best Streak : $streak",
              ),

            ],
          ),
        );

      },

    );

  }

  @override
  Widget build(BuildContext context){

    return Scaffold(


      appBar: AppBar(
        backgroundColor: difficultyColor(),
        title: Text(widget.difficulty.name.toUpperCase()),

      ),

      body: Padding(


        padding: const EdgeInsets.all(20),

        child: Column(

          children: [
            Hero(
              tag: "mathLogo",
              child: Icon(
                Icons.calculate,
                color: difficultyColor(),
                size: 70,
              ),
            ),

            const SizedBox(height: 20),

            Chip(
              avatar: const Icon(Icons.local_fire_department),
              label: Text(
                widget.difficulty.name.toUpperCase(),
              ),
            ),

            Row(

              mainAxisAlignment: MainAxisAlignment.spaceAround,

              children: [

                Chip(
                  label: Text("⭐ $score"),
                ),

                Chip(
                  label: Text("❤️ $lives"),
                ),

                Chip(
                  label: Text("🔥 $streak"),
                ),

                Chip(
                  label: Text("⏱ $seconds s"),
                ),

              ],

            ),

            const Spacer(),

            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                  )
                ],
              ),
              child: Text(
                question,
                style: const TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height:30),

            TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(
                signed: true,
              ),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              decoration: InputDecoration(
                hintText: "Answer",
                prefixIcon: const Icon(Icons.edit),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              onSubmitted: (_) => submit(),
            ),

            const SizedBox(height:25),

            SizedBox(

              width: double.infinity,

              height:55,

              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.send),
                  label: const Text(
                    "Submit",
                    style: TextStyle(fontSize: 22),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: submit,
                ),
              ),

            ),

            const Spacer(),

          ],

        ),

      ),

    );

  }

}