import 'package:flutter/material.dart';
import 'package:mobile_app_v2/ui/loggin_user.dart';
import 'package:mobile_app_v2/ui/register_user.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
      
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      routes: {
        '/':(context) => const LogginUser(),
        '/second': (context) => const RegisterUser(),
      },
      
    );
  }
}
