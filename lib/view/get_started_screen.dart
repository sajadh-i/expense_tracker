import 'package:expense_tracker/core/constants/color_contants.dart';
import 'package:expense_tracker/core/constants/image_constants.dart';
import 'package:expense_tracker/view/sign_up_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.blue.shade900,
              Colors.blueAccent.shade700,
              Colors.lightBlueAccent,
            ],
            begin: Alignment.bottomRight,
            end: Alignment.topLeft,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(
            bottom: 100,
            left: 16,
            right: 16,
            top: 15,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              SizedBox(height: 300),
              Lottie.asset(
                "assets/lottie/setting.json",
                height: 200,
                width: 200,
                repeat: true,
              ),
              Spacer(),
              Row(
                children: [
                  Text(
                    "Welcome to \nExpenses",
                    style: GoogleFonts.brunoAceSc(
                      color: Colors.white,
                      fontSize: 35,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Spacer(),
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignUpScreen(),
                          ),
                        );
                      },
                      icon: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Colors.black,
                        size: 50,
                        weight: 100,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                "The best way to track your expenses.",
                style: GoogleFonts.aBeeZee(color: Colors.white, fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
