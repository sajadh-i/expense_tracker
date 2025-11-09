import 'package:expense_tracker/core/constants/color_contants.dart';
import 'package:expense_tracker/core/constants/image_constants.dart';
import 'package:expense_tracker/model/userdet_model.dart';
import 'package:expense_tracker/service/database_helper.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Updateinfo extends StatefulWidget {
  const Updateinfo({super.key});

  @override
  State<Updateinfo> createState() => _UpdateinfoState();
}

class _UpdateinfoState extends State<Updateinfo>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nicknamecontroller = TextEditingController();
  final TextEditingController totalbalance = TextEditingController();
  final TextEditingController incomepermonth = TextEditingController();
  final DatabaseHelper dbhelper = DatabaseHelper();

  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 600),
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _controller.forward();
    });

    loaduserdata();
  }

  @override
  void dispose() {
    _controller.dispose();
    nicknamecontroller.dispose();
    totalbalance.dispose();
    incomepermonth.dispose();
    super.dispose();
  }

  String? validateNickname(String? value) {
    if (value == null || value.isEmpty) return 'Please enter a nickname';
    if (value.length < 3) return 'Nickname must be at least 3 characters';
    if (value.length > 20) return 'Nickname cannot exceed 20 characters';
    if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(value)) {
      return 'Only letters, numbers, and underscores allowed';
    }
    return null;
  }

  String? validateBalance(String? value) {
    if (value == null || value.isEmpty) return 'Please enter total balance';
    final balance = double.tryParse(value);
    if (balance == null) return 'Please enter a valid number';
    if (balance < 0) return 'Balance cannot be negative';
    if (balance > 999999999) return 'Balance is too large';
    return null;
  }

  String? validateIncome(String? value) {
    if (value == null || value.isEmpty) return 'Please enter income per month';
    final income = double.tryParse(value);
    if (income == null) return 'Please enter a valid number';
    if (income <= 0) return 'Income must be greater than 0';
    if (income > 99999999) return 'Income value is too large';
    return null;
  }

  Future<void> loaduserdata() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      nicknamecontroller.text = prefs.getString('nickname') ?? '';
      totalbalance.text = prefs.getDouble('total_balance')?.toString() ?? '';
      incomepermonth.text =
          prefs.getDouble('income_per_month')?.toString() ?? '';
    });
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    final nickname = nicknamecontroller.text.trim();
    final total = double.parse(totalbalance.text.trim());
    final income = double.parse(incomepermonth.text.trim());

    final existinguser = await dbhelper.getUsers();
    if (existinguser.isNotEmpty) {
      final userid = existinguser.first['id'];
      final user = UserdetModel(
        id: userid,
        nickname: nickname,
        totalbalance: total,
        monthlyincome: income,
      );
      await dbhelper.updateUser(user);
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('nickname', nickname);
    await prefs.setDouble('total_balance', total);
    await prefs.setDouble('income_per_month', income);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("User information updated successfully!")),
      );
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Color(0xFF0A3D62),
        centerTitle: true,
        title: Image.asset(ImageConstants.logoimage, height: 50, width: 50),
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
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
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 50),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  SizedBox(height: 30),
                  Text(
                    "Update Information",
                    style: GoogleFonts.brunoAceSc(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 60),

                  TextFormField(
                    validator: validateNickname,
                    controller: nicknamecontroller,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.person_outline,
                        color: Colors.white,
                      ),
                      labelText: "Nickname",
                      labelStyle: TextStyle(color: Colors.white70),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 2),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 2),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  TextFormField(
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: validateBalance,
                    controller: totalbalance,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.account_balance_wallet,
                        color: Colors.white,
                      ),
                      labelText: "Total Balance",
                      labelStyle: TextStyle(color: Colors.white70),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 2),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 2),
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  TextFormField(
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: validateIncome,
                    controller: incomepermonth,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.monetization_on_outlined,
                        color: Colors.white,
                      ),
                      labelText: "Income per Month",
                      labelStyle: TextStyle(color: Colors.white70),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 2),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.white, width: 2),
                      ),
                    ),
                  ),

                  SizedBox(height: 50),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: _submitForm,
                    child: Text(
                      "Update",
                      style: GoogleFonts.aBeeZee(
                        color: Colors.black,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
