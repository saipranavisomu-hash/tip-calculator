
import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: TipCalculator(),
  ));
}

class TipCalculator extends StatefulWidget {
  const TipCalculator({super.key});

  @override
  State<TipCalculator> createState() => _TipCalculatorState();
}

class _TipCalculatorState extends State<TipCalculator> {
  double bill = 0;
  double tip = 10;
  int people = 1;

  double get tipAmount => bill * tip / 100;

  double get total => bill + tipAmount;

  double get perPerson => total / people;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tip Calculator"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Enter Bill Amount"),

            TextField(
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                hintText: "Enter bill amount",
                prefixText: "₹ ",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  bill = double.tryParse(value) ?? 0;
                });
              },
            ),

            const SizedBox(height: 20),

            Text("Tip Percentage: ${tip.toInt()}%"),

            Slider(
              value: tip,
              min: 0,
              max: 30,
              divisions: 30,
              onChanged: (value) {
                setState(() {
                  tip = value;
                });
              },
            ),

            const SizedBox(height: 15),

            const Text("Split Between People"),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    if (people > 1) {
                      setState(() {
                        people--;
                      });
                    }
                  },
                  icon: const Icon(Icons.remove_circle),
                ),

                Text(
                  "$people",
                  style: const TextStyle(fontSize: 24),
                ),

                IconButton(
                  onPressed: () {
                    setState(() {
                      people++;
                    });
                  },
                  icon: const Icon(Icons.add_circle),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Card(
              color: Colors.deepPurple.shade50,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text("Tip Amount: ₹${tipAmount.toStringAsFixed(2)}"),

                    const SizedBox(height: 10),

                    Text("Total Bill: ₹${total.toStringAsFixed(2)}"),

                    const SizedBox(height: 10),

                    Text(
                      "Per Person: ₹${perPerson.toStringAsFixed(2)}",
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
