import 'package:flutter/material.dart';

class New extends StatefulWidget {
  const New({super.key});

  @override
  State<New> createState() => _NewState();
}

class _NewState extends State<New> {
  TextEditingController weightController = TextEditingController();
  TextEditingController mailPointsController = TextEditingController();

  double mail1 = 0;
  double totalMail = 0;

  void calculate() {
    double weight = double.tryParse(weightController.text) ?? 0;
    double points = double.tryParse(mailPointsController.text) ?? 1;

    setState(() {
      mail1 = weight / points;
      totalMail = mail1 - weight;
    });
  }

  void clearAll() {
    weightController.clear();
    mailPointsController.clear();
    setState(() {
      mail1 = 0;
      totalMail = 0;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text("Chandi Mail"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            /// RESULT FIELDS (TOP)
            Card(
              child: ListTile(
                title: const Text("Mail 1"),
                trailing: Text(
                  mail1.toStringAsFixed(2),
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),

            Card(
              child: ListTile(
                title: const Text("Total Mail"),
                trailing: Text(
                  totalMail.toStringAsFixed(2),
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// INPUT FIELDS
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Weight",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: mailPointsController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Mail Points",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            /// BUTTONS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: calculate,
                  child: const Text("Calculate"),
                ),
                ElevatedButton(
                  onPressed: clearAll,
                  style: ElevatedButton.styleFrom(

                  ),
                  child: const Text("Clear"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
