import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'Bank.dart';
import 'Manager.dart';
import 'signIn.dart';

void main() {
  runApp(const MyApp());
}

Manager account = Manager();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

String username = '';
String password = '';

class _MyHomePageState extends State<MyHomePage> {
  String catFact = "Loading cat fact...";

  @override
  void initState() {
    super.initState();
    fetchCatFact();


    Timer.periodic(Duration(seconds: 10), (timer) {
      fetchCatFact();
    });
  }

  Future<void> fetchCatFact() async {
    try {
      final response =
      await http.get(Uri.parse("https://cat-fact.herokuapp.com/facts"));

      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);
        setState(() {
          catFact = data[(DateTime.now().millisecond % data.length)]['text'];
        });
      } else {
        setState(() => catFact = "Failed to load cat fact.");
      }
    } catch (e) {
      setState(() => catFact = "Error fetching cat fact.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 20,
            right: 20,
            child: Container(
              padding: EdgeInsets.all(10),
              width: 200,
              decoration: BoxDecoration(
                color: Colors.yellow[200],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.black45),
              ),
              child: Text(
                catFact,
                style: TextStyle(fontSize: 12),
              ),
            ),
          ),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  margin: const EdgeInsets.all(10.0),
                  width: 240,
                  height: 48.0,
                  child: TextField(
                    onChanged: (text) {
                      setState(() => username = text);
                    },
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Enter Username',
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      margin: const EdgeInsets.all(10.0),
                      width: 240,
                      height: 48.0,
                      child: TextField(
                        onChanged: (pass) {
                          setState(() => password = pass);
                        },
                        obscureText: true,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          hintText: 'Enter Password',
                        ),
                      ),
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: () {
                    if (account.accountCheck(username, password)) {
                      context.go('/bank');
                    } else {
                      showDialog<String>(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) {
                          Future.delayed(Duration(seconds: 1), () {
                            Navigator.of(context).pop();
                          });
                          return AlertDialog(
                            title: Text('Warning!'),
                            content:
                            Text('Please make an account first...'),
                          );
                        },
                      );
                    }
                  },
                  child: const Text('Go'),
                ),
                TextButton(
                  onPressed: () => context.go('/signUp'),
                  child: Text('Sign Up'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

final GoRouter _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return MyHomePage();
      },
      routes: [
        GoRoute(
          path: 'signUp',
          builder: (BuildContext context, GoRouterState state) {
            return SignIn();
          },
        ),
        GoRoute(
          path: 'bank',
          builder: (BuildContext context, GoRouterState state) {
            return Bank();
          },
        ),
      ],
    ),
  ],
);