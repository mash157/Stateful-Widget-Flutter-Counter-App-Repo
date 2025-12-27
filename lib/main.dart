import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Stateful Widget Demo',
      home: HomeScreen(),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black54),
        useMaterial3: true,
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Stateful Widget Basic Flutter App'),
        centerTitle: true,
        backgroundColor: Colors.black54,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          children: [
            Text(counter.toString(), style: TextStyle(fontSize: 24)),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                foregroundColor: Colors.white,
                minimumSize: const Size(200, 60),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),

                elevation: 8,
              ), // closing parenthesis for styleFrom

              onPressed: () {
                // Increment the counter and update the UI on button press
                ++counter;
                setState(() {});
              },

              icon: Icon(Icons.add, size: 30),
              label: Text('Add Item', style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}
