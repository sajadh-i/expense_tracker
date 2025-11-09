import 'package:expense_tracker/core/constants/color_contants.dart';
import 'package:expense_tracker/core/constants/image_constants.dart';
import 'package:expense_tracker/model/userdet_model.dart';
import 'package:expense_tracker/service/database_helper.dart';
import 'package:expense_tracker/view/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nicknameController = TextEditingController();
  final TextEditingController totalBalanceController = TextEditingController();
  final TextEditingController incomeController = TextEditingController();

  final DatabaseHelper dbHelper = DatabaseHelper();

  late final AnimationController _animationController;
  late final Animation<double> _fadeAnimation;

  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    // Initialize safely
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() => _isInitialized = true);
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    nicknameController.dispose();
    totalBalanceController.dispose();
    incomeController.dispose();
    super.dispose();
  }

  String? validateNickname(String? value) {
    if (value == null || value.isEmpty) return 'Please enter a nickname';
    if (value.length < 3) return 'Nickname must be at least 3 characters';
    if (value.length > 20) return 'Nickname cannot exceed 20 characters';
    return null;
  }

  String? validateBalance(String? value) {
    if (value == null || value.isEmpty) return 'Please enter total balance';
    final balance = double.tryParse(value);
    if (balance == null) return 'Please enter a valid number';
    if (balance < 0) return 'Balance cannot be negative';
    return null;
  }

  String? validateIncome(String? value) {
    if (value == null || value.isEmpty) return 'Please enter income per month';
    final income = double.tryParse(value);
    if (income == null) return 'Please enter a valid number';
    if (income <= 0) return 'Income must be greater than 0';
    return null;
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final nickname = nicknameController.text.trim();
      final total = double.parse(totalBalanceController.text.trim());
      final income = double.parse(incomeController.text.trim());

      final user = UserdetModel(
        nickname: nickname,
        totalbalance: total,
        monthlyincome: income,
      );

      await dbHelper.initdb();
      await dbHelper.insertUser(user);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('nickname', nickname);
      await prefs.setDouble('totalBalance', total);
      await prefs.setDouble('monthlyIncome', income);
      await prefs.setBool('isLoggedIn', true);

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Homescreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator(color: Colors.white)),
      );
    }

    return Scaffold(
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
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
          child: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    SizedBox(height: 40),
                    Lottie.asset(
                      'assets/lottie/setting.json',
                      height: 150,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(height: 10),

                    Text(
                      "You are just one step away!",
                      style: GoogleFonts.bizUDGothic(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 170),

                    _buildTextField(
                      "Nickname",
                      nicknameController,
                      validateNickname,
                    ),
                    SizedBox(height: 16),
                    _buildTextField(
                      "Total Balance",
                      totalBalanceController,
                      validateBalance,
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                    SizedBox(height: 16),
                    _buildTextField(
                      "Monthly Income",
                      incomeController,
                      validateIncome,
                      keyboardType: TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),

                    const SizedBox(height: 60),

                    ScaleTransition(
                      scale: _fadeAnimation,
                      child: ElevatedButton(
                        onPressed: _submitForm,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: ColorContants.primaycolor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 80,
                            vertical: 16,
                          ),
                          elevation: 8,
                        ),
                        child: Text(
                          "Let’s Go",
                          style: GoogleFonts.aBeeZee(
                            fontSize: 22,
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
        ),
      ),
    );
  }

  Widget _buildTextField(
    String hint,
    TextEditingController controller,
    String? Function(String?)? validator, {
    TextInputType? keyboardType,
  }) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: keyboardType,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.white70),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white38, width: 1.2),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white, width: 2),
          ),
        ),
      ),
    );
  }
}
