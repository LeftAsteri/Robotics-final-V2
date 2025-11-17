import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'main.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignIn();
}

String newUser = '';
String newPass = '';

class _SignIn extends State<SignIn> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Sign Up'),
            Container(
              margin: const EdgeInsets.all(10.0),
              width: 240,
              height: 48.0,
              child: TextField(
                onChanged: (text) {
                  setState(() {
                    newUser = text;
                  });
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter Username',
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.all(10.0),
              width: 240,
              height: 48.0,
              child: TextField(
                obscureText: true,
                onChanged: (text) {
                  setState(() {
                    newPass = text;
                  });
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter Password',
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (!account.accountCheck(newUser, newPass)) {
                  showDialog<String>(
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                      title: const Text('Success!'),
                      content: const Text('Successfully Registered!'),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context, 'OK');
                            context.pop();
                          },
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                } else {
                  showDialog<String>(
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                      title: const Text('Warning!'),
                      content: const Text('Already registered!'),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context, 'OK');

                          },
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                }
                account.register(newUser, newPass);
              },
              child: Text('Register'),
            ),
          ],
        ),
      ),
    );
  }
}
