import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// STATELESS WIDGET is a widget that never changes
// Like an ID card – once printed it stays the same
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Info App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

// SCAFFOLD provides the basic structure of the app
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // APP BAR
      appBar: AppBar(
        title: const Text("My Student Card"),
        backgroundColor: Colors.blue,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              print("Settings pressed");
            },
          ),
        ],
      ),

      // BODY
      body: const Center(
        child: Text("Welcome to my first app!"),
      ),

      // FLOATING BUTTON
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("FAB pressed");
        },
        child: const Icon(Icons.add),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

// STATELESS WIDGET - Like a printed photo
class PrintedPhoto extends StatelessWidget {
  final String personName;
  final String dateTaken;

  const PrintedPhoto({
    super.key,
    required this.personName,
    required this.dateTaken,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Person: $personName"),
        Text("Date: $dateTaken"),
      ],
    );
  }
}

// STATEFUL WIDGET - Like a whiteboard that can change
class Whiteboard extends StatefulWidget {
  const Whiteboard({super.key});

  @override
  State<Whiteboard> createState() => _WhiteboardState();
}

class _WhiteboardState extends State<Whiteboard> {
  String message = "Hello";
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(message),
        Text("Count: $counter"),
        ElevatedButton(
          onPressed: () {
            setState(() {
              message = "World";
              counter++;
            });
          },
          child: const Text("Change"),
        ),
      ],
    );
  }
}