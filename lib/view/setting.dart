// import 'package:expense_tracker/core/constants/color_contants.dart';
// import 'package:expense_tracker/model/userdet_model.dart';
// import 'package:expense_tracker/service/database_helper.dart';
// import 'package:expense_tracker/view/sign_up_screen.dart';
// import 'package:expense_tracker/view/updateinfo.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:sqflite/sqflite.dart';

// class Setting extends StatefulWidget {
//   const Setting({super.key});

//   @override
//   State<Setting> createState() => _SettingState();
// }

// class _SettingState extends State<Setting> {
//   UserdetModel? user;
//   final DatabaseHelper dbhelper = DatabaseHelper();
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     loaduser();
//   }

//   Future<void> loaduser() async {
//     List<Map<String, dynamic>> result = await dbhelper.getUsers();
//     if (result.isNotEmpty) {
//       setState(() {
//         user = UserdetModel(
//           id: result.first["id"],
//           nickname: result.first["nickname"],
//           totalbalance: result.first["total_balance"],
//           monthlyincome: result.first["monthly_income"],
//         );
//       });
//     }
//   }

//   Future<void> _logout() async {

//     final prefs = await SharedPreferences.getInstance();
//     await prefs.clear();

//     final db = await dbhelper.database;
//     await db.delete('user');
//     await db.delete('categories');
//     await db.delete('transactions');

//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(const SnackBar(content: Text("Logged out successfully")));

//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (context) => SignUpScreen()),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         foregroundColor: Colors.white,
//         backgroundColor: Colors.black,
//         title: Text(
//           "Settings",
//           style: GoogleFonts.bizUDGothic(
//             color: Colors.white,
//             fontSize: 24,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ),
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
//         child: Padding(
//           padding: const EdgeInsets.all(40),
//           child: user == null
//               ? Center(child: CircularProgressIndicator())
//               : Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   spacing: 10,
//                   children: [
//                     Text(
//                       maxLines: 2,
//                       "Welcome \n ${user!.nickname}",
//                       style: GoogleFonts.brunoAceSc(
//                         color: Colors.white,
//                         fontSize: 40,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     SizedBox(height: 100),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           "Update information",
//                           style: GoogleFonts.aBeeZee(
//                             color: Colors.white,
//                             fontSize: 24,
//                           ),
//                         ),
//                         IconButton(
//                           onPressed: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (context) => Updateinfo(),
//                               ),
//                             ).then((value) {
//                               loaduser();
//                             });
//                           },
//                           icon: Icon(
//                             Icons.arrow_forward_ios,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ],
//                     ),
//                     Divider(color: Colors.grey, thickness: 1, height: 1),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           "About  Us",
//                           style: GoogleFonts.aBeeZee(
//                             color: Colors.white,
//                             fontSize: 24,
//                           ),
//                         ),
//                         IconButton(
//                           onPressed: () {},
//                           icon: Icon(
//                             Icons.arrow_forward_ios,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ],
//                     ),
//                     Divider(color: Colors.grey, thickness: 1, height: 1),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           "Rate app",
//                           style: GoogleFonts.aBeeZee(
//                             color: Colors.white,
//                             fontSize: 24,
//                           ),
//                         ),
//                         IconButton(
//                           onPressed: () {},
//                           icon: Icon(
//                             Icons.arrow_forward_ios,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ],
//                     ),
//                     Divider(color: Colors.grey, thickness: 1, height: 1),
//                     SizedBox(height: 100),
//                     TextButton(
//                       onPressed: () {
//                         _logout();
//                       },
//                       child: Text(
//                         "Logout",
//                         style: TextStyle(color: Colors.white, fontSize: 20),
//                       ),
//                     ),
//                   ],
//                 ),
//         ),
//       ),
//     );
//   }
// }
import 'package:expense_tracker/core/constants/color_contants.dart';
import 'package:expense_tracker/model/userdet_model.dart';
import 'package:expense_tracker/service/database_helper.dart';
import 'package:expense_tracker/view/sign_up_screen.dart';
import 'package:expense_tracker/view/updateinfo.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> with SingleTickerProviderStateMixin {
  UserdetModel? user;
  final DatabaseHelper dbhelper = DatabaseHelper();
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    loaduser();

    // Animation setup
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..forward();

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  Future<void> loaduser() async {
    List<Map<String, dynamic>> result = await dbhelper.getUsers();
    if (result.isNotEmpty) {
      setState(() {
        user = UserdetModel(
          id: result.first["id"],
          nickname: result.first["nickname"],
          totalbalance: result.first["total_balance"],
          monthlyincome: result.first["monthly_income"],
        );
      });
    }
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    final db = await dbhelper.database;
    await db.delete('user');
    await db.delete('categories');
    await db.delete('transactions');

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Logged out successfully")));

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => SignUpScreen()),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget buildSettingOption(String title, VoidCallback onTap) {
    return ScaleTransition(
      scale: _fadeAnimation,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [const Color(0xFF1B6CA8), const Color(0xFF0A3D62)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.blueAccent.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(2, 3),
            ),
          ],
        ),
        child: ListTile(
          title: Text(
            title,
            style: GoogleFonts.aBeeZee(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w400,
            ),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white),
          onTap: onTap,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF0A3D62),
        foregroundColor: Colors.white,
        title: Text(
          "Settings",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomRight,
            end: Alignment.topLeft,
            colors: [Color(0xFF0A3D62), Color(0xFF1B6CA8), Color(0xFF74B9FF)],
          ),
        ),
        child: user == null
            ? Center(child: CircularProgressIndicator(color: Colors.white))
            : SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(30),
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Lottie animation
                      Lottie.asset('assets/lottie/setting.json', height: 180),
                      const SizedBox(height: 20),

                      // Welcome Text
                      Text(
                        "Welcome, ${user!.nickname}",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.brunoAceSc(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 60),

                      // Setting Options
                      buildSettingOption("Update Information", () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Updateinfo(),
                          ),
                        ).then((value) {
                          loaduser();
                        });
                      }),
                      buildSettingOption("About Us", () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("About Us page coming soon!"),
                          ),
                        );
                      }),
                      buildSettingOption("Rate App", () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Thank you for rating!"),
                          ),
                        );
                      }),

                      const SizedBox(height: 80),

                      // Logout button
                      ScaleTransition(
                        scale: _fadeAnimation,
                        child: ElevatedButton.icon(
                          onPressed: _logout,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(
                              vertical: 14,
                              horizontal: 60,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          icon: Icon(Icons.logout, color: Colors.blueAccent),
                          label: Text(
                            "Logout",
                            style: TextStyle(
                              color: Colors.blueAccent,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
