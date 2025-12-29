import 'package:flutter/material.dart';

void main() =>
    runApp(MaterialApp(home: SumOfTwo(), debugShowCheckedModeBanner: false));

  

class SumOfTwo extends StatefulWidget {
  const SumOfTwo({super.key});

  @override
  _SumOfTwoState createState() => _SumOfTwoState();
}

class _SumOfTwoState extends State<SumOfTwo> {
  final num1 = TextEditingController();
  final num2 = TextEditingController();
  String result = '';

  void add() {
    if (num1.text.isEmpty || num2.text.isEmpty) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('Error'),
          content: Text('Please enter both numbers.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('OK'),
            ),
          ],
        ),
      );
      return;
    }
    setState(() {
      int a = int.parse(num1.text);
      int b = int.parse(num2.text);
      result = 'The sum of $a and $b is ${a + b}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sum of Two'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Enter the first number:'),
            TextField(controller: num1, keyboardType: TextInputType.number),
            SizedBox(height: 15),
            Text('Enter the second number:'),
            TextField(controller: num2, keyboardType: TextInputType.number),
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: add,
              child: Text('+', style: TextStyle(fontSize: 24)),
            ),
            SizedBox(height: 20),
            Text(
              result,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
