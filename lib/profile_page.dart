import 'package:flutter/material.dart';
import 'package:my_app/summary_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController userCityController = TextEditingController();
  TextEditingController userAgeController = TextEditingController();
  TextEditingController userNationalityController = TextEditingController();
  TextEditingController userHobbyController = TextEditingController();

  String? selectedHobby;
  List<String> items = ["Reading", "Sports", "Traveling"];
  List<String> hobbies = [];

  void _addHobby(String newHobby) {
    if (newHobby.isNotEmpty && !items.contains(newHobby)) {
      setState(() {
        items.add(newHobby);
        hobbies.add(newHobby);
        selectedHobby = newHobby;
      });
      userHobbyController.clear();
    }
  }

  void _saveHobby() {
    if (selectedHobby != null && !hobbies.contains(selectedHobby!)) {
      setState(() {
        hobbies.add(selectedHobby!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile Page"),
        backgroundColor: Colors.deepOrange,
      ),
      body: Center(
        child: Column(
          children: [
            TextField(
              controller: userNameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                fillColor: Colors.white,
                filled: true,
                labelText: "Name",
              ),
            ),
            TextField(
              controller: userCityController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                fillColor: Colors.white,
                filled: true,
                labelText: "City",
              ),
            ),
            TextField(
              controller: userAgeController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                fillColor: Colors.white,
                filled: true,
                labelText: "Age",
              ),
            ),
            TextField(
              controller: userNationalityController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                fillColor: Colors.white,
                filled: true,
                labelText: "Nationality",
              ),
            ),
            TextField(
              controller: userHobbyController,
              decoration: InputDecoration(
                labelText: 'Add new hobby',
                suffixIcon: IconButton(
                  icon: Icon(Icons.add),
                  onPressed: () {
                    _addHobby(userHobbyController.text.trim());
                  },
                ),
              ),
            ),
            SizedBox(height: 20),
            DropdownButton<String>(
              hint: Text("Select a hobby"),
              value: selectedHobby,
              isExpanded: true,
              items: items.map((item) {
                return DropdownMenuItem(value: item, child: Text(item));
              }).toList(),

              onChanged: (value) {
                setState(() {
                  if (value != null && !hobbies.contains(value)) {
                    hobbies.add(value);
                  }
                });
              },
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: _saveHobby,
              child: Text("Add selected hobby to list"),
            ),
            SizedBox(height: 10),
            Text("Hobbies: ${hobbies.join(', ')}"),
            SizedBox(height: 50),
            ElevatedButton(
              onPressed: () {
                final userName = userNameController.text.trim();
                final userCity = userCityController.text.trim();
                final userAge = userAgeController.text.trim();
                final userNationality = userNationalityController.text.trim();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SummaryPage(
                      name: userName,
                      city: userCity,
                      age: userAge,
                      Nationality: userNationality,
                      hoppies: hobbies,
                    ),
                  ),
                );
              },

              child: Text("save"),
            ),
          ],
        ),
      ),
    );
  }
}
