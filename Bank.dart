import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:async';

import 'main.dart';

class Bank extends StatefulWidget {
  const Bank({super.key});

  @override
  State<Bank> createState() => _Bank();
}

class _Bank extends State<Bank> {
  String user = account.getUser(account.getNumber(username, password));
  double cash = account.getCash(account.getNumber(username, password));
  double debt = account.getDebt(account.getNumber(username, password));
  double amount = 0.0;
  Future<double>? btc;
  Timer? timer;

  Future<double> getBTC() async {
    final response = await http.get(
      Uri.parse("https://api.coindesk.com/v1/bpi/currentprice.json"),
    );
    final data = jsonDecode(response.body);
    return data["bpi"]["USD"]["rate_float"] * 1.0;
  }

  Future<String> getJoke() async {
    try {
      final response = await http.get(
        Uri.parse("https://official-joke-api.appspot.com/random_joke"),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return "${data['setup']}\n${data['punchline']}";
      } else {
        return "Couldn't fetch a joke right now.";
      }
    } catch (e) {
      return "Error fetching joke.";
    }
  }

  @override
  void initState() {
    super.initState();
    btc = getBTC();
    timer = Timer.periodic(Duration(minutes: 5), (_) {
      setState(() {
        btc = getBTC();
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Welcome $user'),
            FutureBuilder<double>(
              future: btc,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Text('Did you know the current Bitcoin Price is ...');
                } else if (snapshot.hasError) {
                  return Text('Did you know the current Bitcoin Price is unavailable');
                } else {
                  return Text('Did you know the current Bitcoin Price is \$${snapshot.data!.toStringAsFixed(2)}');
                }
              },
            ),
            Text('Amount: \$$cash'),
            Text('Debt: \$$debt'),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(' '),
                    Container(
                      width: 200,
                      height: 100,
                      child: TextField(
                        keyboardType: TextInputType.numberWithOptions(decimal: true),
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                        ],
                        onChanged: (text) {
                          amount = double.tryParse(text) ?? 0.0;
                        },
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              account.updateCash(
                                amount,
                                account.getNumber(username, password),
                              );
                              cash = account.getCash(account.getNumber(username, password));
                              debt = account.getDebt(account.getNumber(username, password));
                            });
                          },
                          child: Text('Deposit'),
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            if (account.checkDebt(account.getNumber(username, password))) {
                              setState(() {
                                account.updateCash(
                                  -amount,
                                  account.getNumber(username, password),
                                );
                                cash = account.getCash(account.getNumber(username, password));
                                debt = account.getDebt(account.getNumber(username, password));
                              });
                            } else {
                              String joke = await getJoke();
                              showDialog<String>(
                                context: context,
                                barrierDismissible: false,
                                builder: (context) {
                                  Future.delayed(Duration(seconds: 2), () {
                                    Navigator.of(context).pop();
                                  });
                                  return AlertDialog(
                                    title: Text('Sorry :('),
                                    content: Text(
                                      'You have outstanding debt, here’s a joke to lighten the load:\n\n$joke',
                                    ),
                                  );
                                },
                              );
                            }
                          },
                          child: Text('Withdrawl'),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
