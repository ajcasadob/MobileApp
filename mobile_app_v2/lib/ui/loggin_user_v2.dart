import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LogginUserV2 extends StatefulWidget {
  const LogginUserV2({super.key});

  @override
  State<LogginUserV2> createState() => _LogginUserV2State();
}

class _LogginUserV2State extends State<LogginUserV2> {

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose(){
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {



    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/images/Login.svg',
              width: 100,
              height: 100,
            ),const SizedBox(height: 32),

            const Text(
              'Comunidad Vecinal',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.normal,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Accede a tu portal de gestión comunitaria',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
          ],
        ),
      )),
    );
  }
}