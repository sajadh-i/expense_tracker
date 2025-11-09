// import 'package:expense_tracker/core/constants/color_contants.dart';
// import 'package:expense_tracker/core/constants/image_constants.dart';
// import 'package:expense_tracker/view/get_started_screen.dart';
// import 'package:expense_tracker/view/homescreen.dart';
// import 'package:expense_tracker/view/sign_up_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     checklogin();
//   }

//   Future<void> checklogin() async {
//     final prefs = await SharedPreferences.getInstance();
//     await Future.delayed(Duration(seconds: 4));

//     bool? isLoggedIn = prefs.getBool('isLoggedIn');
//     if (isLoggedIn == true) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => Homescreen()),
//       );
//     } else {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => GetStartedScreen()),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         height: double.infinity,
//         width: double.infinity,
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.bottomRight,
//             end: Alignment.topLeft,
//             colors: [
//               ColorContants.primaycolor,
//               ColorContants.secondarycolor,
//               Colors.black,
//             ],
//           ),
//         ),
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Image.asset(ImageConstants.logoimage, height: 100, width: 100),
//               Text(
//                 "Expense",
//                 style: GoogleFonts.brunoAceSc(
//                   color: Colors.white,
//                   fontSize: 50,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:expense_tracker/core/constants/color_contants.dart';
import 'package:expense_tracker/core/constants/image_constants.dart';
import 'package:expense_tracker/view/get_started_screen.dart';
import 'package:expense_tracker/view/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart'; // ✅ Add this import for Lottie
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    checkLogin(); // ✅ Check login status on startup
  }

  // ✅ Function to check login using SharedPreferences
  Future<void> checkLogin() async {
    final prefs = await SharedPreferences.getInstance();

    // Simulate a small delay so user can see the splash screen
    await Future.delayed(const Duration(seconds: 4));

    bool? isLoggedIn = prefs.getBool('isLoggedIn');

    // ✅ Navigate based on login status
    if (isLoggedIn == true) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Homescreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const GetStartedScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ✅ Replace your logo image with a Lottie animation
              Lottie.asset(
                'assets/lottie/setting.json', // your Lottie file
                height: 150,
                width: 150,
                repeat: true,
              ),

              const SizedBox(height: 20),

              // ✅ App name
              Text(
                "Expense",
                style: GoogleFonts.brunoAceSc(
                  color: Colors.white,
                  fontSize: 50,
                  fontWeight: FontWeight.w600,
                ),
              ),

              Text(
                "Tracker",
                style: GoogleFonts.brunoAceSc(
                  color: Colors.white70,
                  fontSize: 35,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
