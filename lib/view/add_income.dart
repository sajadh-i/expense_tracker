import 'package:expense_tracker/core/constants/color_contants.dart';
import 'package:expense_tracker/model/transationalmodel.dart';
import 'package:expense_tracker/service/database_helper.dart';
import 'package:expense_tracker/view/homescreen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class AddIncome extends StatefulWidget {
  const AddIncome({super.key});

  @override
  State<AddIncome> createState() => _AddIncomeState();
}

class _AddIncomeState extends State<AddIncome> {
  TextEditingController incomecontroller = TextEditingController();
  TextEditingController discription = TextEditingController();
  TextEditingController category = TextEditingController();
  TextEditingController transationdate = TextEditingController();
  final DatabaseHelper dbhelper = DatabaseHelper();
  DateTime? selecteddate;
  String? formatteddate;
  Future<void> pickdate() async {
    selecteddate = await await showDatePicker(
      context: context,
      firstDate: DateTime(1947),
      lastDate: DateTime(2050),
    );
    if (selecteddate != null) {
      formatteddate = DateFormat('dd-MM-yy').format(selecteddate!);
      setState(() {
        transationdate.text = formatteddate!;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        foregroundColor: Colors.white,
        centerTitle: true,
        backgroundColor: Color(0xFF0A3D62),
        title: Row(
          children: [
            Text(
              "Add Income",
              style: GoogleFonts.aBeeZee(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.w500,
              ),
            ),
            Icon(Icons.arrow_downward, size: 30, color: Colors.white),
          ],
        ),
      ),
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
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30),
                  _enteramountsection(),

                  _inputfeild(),
                ],
              ),
            ),
            _pressbutton(),
          ],
        ),
      ),
    );
  }

  Widget _enteramountsection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "How much?",
            style: GoogleFonts.aBeeZee(color: Colors.white, fontSize: 16),
          ),

          TextFormField(
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter income per month';
              }
              final income = double.tryParse(value);
              if (income == null) {
                return 'Please enter a valid number';
              }
              if (income <= 0) {
                return 'Income must be greater than 0';
              }
              if (income > 99999999) {
                return 'Income value is too large';
              }
              return null;
            },
            controller: incomecontroller,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.start,
            style: TextStyle(
              color: Colors.white,
              fontSize: 100, // Big like the "0" in the design
              fontWeight: FontWeight.w300,
            ),
            decoration: const InputDecoration(
              hintText: "0",
              hintStyle: TextStyle(
                color: Colors.white,
                fontSize: 100,
                fontWeight: FontWeight.w400,
              ),
              border: InputBorder.none,
            ),
          ),
        ],
      ),
    );
  }

  Widget _pressbutton() {
    return Positioned(
      bottom: -90,
      right: -90,
      child: GestureDetector(
        onTap: () async {
          final transaction = Transational(
            title: category.text,
            amount: double.tryParse(incomecontroller.text) ?? 0,
            type: "income",
            date: transationdate.text,
            note: discription.text,
          );
          await dbhelper.insertTransaction(transaction);
          Navigator.pop(context, true);
        },
        child: CircleAvatar(
          backgroundColor: Colors.white,
          radius: 150,
          child: Stack(
            children: [
              Positioned(
                top: 50,
                left: 50,
                child: Icon(
                  Icons.check,
                  size: 150,
                  color: Colors.blueAccent.shade400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputfeild() {
    return Padding(
      padding: const EdgeInsets.all(25),
      child: Column(
        children: [
          TextFormField(
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'must enter Discription';
              }
            },
            controller: discription,
            decoration: InputDecoration(
              hintText: "Discription",
              hintStyle: TextStyle(color: Colors.white),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white, width: 2),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white, width: 2),
              ),
            ),
            style: TextStyle(color: Colors.white),
          ),
          TextFormField(
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'must enter category';
              }
            },
            controller: category,
            decoration: InputDecoration(
              hintText: "Category",
              hintStyle: TextStyle(color: Colors.white),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white, width: 2),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white, width: 2),
              ),
            ),
            style: TextStyle(color: Colors.white),
          ),
          TextFormField(
            validator: (value) {
              if (value == null) {
                return 'must have date';
              }
            },
            onTap: () {
              pickdate();
            },
            controller: transationdate,
            decoration: InputDecoration(
              hintText: "Tansation Date",
              hintStyle: TextStyle(color: Colors.white),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white, width: 2),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white, width: 2),
              ),
            ),
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
