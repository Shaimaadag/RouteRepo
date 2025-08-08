import 'package:flutter/material.dart';

class SummaryPage extends StatelessWidget {
  final String name;
  final String city;
  final String age;
  final String Nationality;
  final List<String> hoppies;

  SummaryPage({
    required this.name,
    required this.city,
    required this.age,
    required this.Nationality,
    required this.hoppies,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Summary Page"),
        backgroundColor: Colors.deepOrange,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('name: $name'),
            Text('city: $city'),
            Text('age: $age'),
            Text('Nationality: $Nationality'),
            Text('hoppies: $hoppies'),
          ],
        ),
      ),
    );
  }
}
