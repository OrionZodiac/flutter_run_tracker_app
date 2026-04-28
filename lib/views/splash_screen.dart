import 'package:flutter/material.dart';
import 'show_all_run_ui.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => ShowAllRunUi()),
      );
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/runtrack.png',
            width: 200,
            height: 200,
            fit: BoxFit.cover,
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            'Run Tracker',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.pink[100],
            ),
          ),
          SizedBox(height: 200,),
            Row(
            mainAxisAlignment: MainAxisAlignment.center,
             children: [

              Icon(
                Icons.copyright,
                  color: Colors.black
                  ),

                Text(
                  "2026 Run Tracker",

                  style: TextStyle(
                    color: Colors.black
                  ),
                  ),  
             ],
            ),

            Text(
                    "Created by Apisit Prachakool",

                    style: TextStyle(
                      color: Colors.black
                    ),
                  )
        ],
      )),
    );
  }
}