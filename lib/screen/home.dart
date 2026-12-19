import 'package:flutter/material.dart';
import 'package:lab_1/components/block.dart';
import 'package:lab_1/components/mood_selector.dart';

class HomePage extends StatelessWidget {
  final bool isDarkMode;
  final void Function() onToggleTheme;
  final Widget someBar;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.someBar,
  });

  //Declaring a function
  void doSomething() {
    //print hello
    print("Hello World");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: doSomething,
          icon: const Icon(Icons.menu)
        ),
        backgroundColor: Colors.blue,
        title: const Text("Profile"),
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: onToggleTheme,
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            ClipOval(
              child: Image.asset(
                'assets/images/profile.jpeg',
                width: 200,
                height: 200,
                fit: BoxFit.cover,
              )
            ),
            const SizedBox(height: 10),
            const Text(
              "Ayesha",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(88.888),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.school, size: 17, color: Colors.yellow),
                  SizedBox(width: 4),
                  Text(
                    "Student",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            const MoodSelector(),

            const SizedBox(height: 20),
            
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Block(
                    "Music",
                    "assets/images/image.png",
                    colour: Colors.green,
                    number: 19,
                  ),
                  Block(
                    "Travel",
                    "assets/images/travel.jpg",
                    colour: Colors.green,
                  ),
                  Block(
                    "Food",
                    "assets/images/food.jpg",
                    colour: Colors.green,
                  ),
                  Block(
                    "bla bla bla",
                    "assets/images/image.png",
                    colour: Colors.purpleAccent,
                  ),
                ],
              )
            )
          ],
        ),
      ),
      bottomNavigationBar: someBar,
    );
  }
}