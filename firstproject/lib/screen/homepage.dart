import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {

  String title = '';
  TextEditingController number1 = TextEditingController();
  TextEditingController number2 = TextEditingController();
  double total = 0;

  @override
  void initState() {
    title = 'WELCOME TO CALCULATOR';
    number1.text = '0';
    number2.text = '0';
    super.initState();
  }

  void addNumbers(){
    setState(() {
      total = double.parse(number1.text) + double.parse(number2.text);
    });
  }

  void subtractNumbers(){
    setState(() {
      total = double.parse(number1.text) - double.parse(number2.text);
    });
  }

  void multiplyNumbers(){
    setState(() {
      total = double.parse(number1.text) * double.parse(number2.text);
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Text(title),
          ),
          SizedBox(height: 20),
          TextField(controller: number1),
          SizedBox(height: 20),
          TextField(controller: number2),
          ElevatedButton(onPressed: (){addNumbers();}, child: Text("Addition")),
          SizedBox(height: 20),
          ElevatedButton(onPressed: (){subtractNumbers();}, child: Text("Subtraction")),
          SizedBox(height: 20),
          ElevatedButton(onPressed: (){multiplyNumbers();}, child: Text("Multiplication")),
          SizedBox(height: 20),
          Text("Total is $total"),
        ],
      ),
    );
    }
}
