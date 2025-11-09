// import 'package:expense_tracker/core/constants/color_contants.dart';

// import 'package:expense_tracker/service/database_helper.dart';
// import 'package:expense_tracker/widget/customchart.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:intl/intl.dart';

// class Transationpage extends StatefulWidget {
//   const Transationpage({super.key});

//   @override
//   State<Transationpage> createState() => _TransationpageState();
// }

// class _TransationpageState extends State<Transationpage> {
//   List<Map<String, dynamic>> allTransactions = [];
//   final DatabaseHelper dbhelper = DatabaseHelper();
//   bool isExpenseSelected = true;
//   final Map<String, IconData> categoryIcons = {
//     'Food': Icons.restaurant,
//     'Transport': Icons.directions_bus,
//     'Shopping': Icons.shopping_bag,
//     'Entertainment': Icons.movie,
//     'Salary': Icons.payments,
//     'Rent': Icons.home,
//     'Bills': Icons.receipt_long,
//     'Travel': Icons.flight_takeoff,
//     'Health': Icons.health_and_safety,
//     'Others': Icons.category,
//   };

//   double? totalincome;
//   double? totalexpense;
//   @override
//   void initState() {
//     super.initState();
//     loadtransations();
//   }

//   Future<void> loadtransations() async {
//     final data = await dbhelper.getTransations();
//     setState(() {
//       allTransactions = data;
//     });
//     await calculateTotals();
//   }

//   List<Map<String, dynamic>> filteredTransactions() {
//     if (isExpenseSelected) {
//       return allTransactions
//           .where((element) => element['type'] == "expense")
//           .toList();
//     } else {
//       return allTransactions
//           .where((element) => element['type'] == "income")
//           .toList();
//     }
//   }

//   Future<void> calculateTotals() async {
//     final db = await dbhelper.database;
//     final transactions = await db.query('transactions');

//     double income = 0;
//     double expense = 0;

//     for (var row in transactions) {
//       if (row['type'] == 'income') {
//         income += (row['amount'] as num).toDouble();
//       } else if (row['type'] == 'expense') {
//         expense += (row['amount'] as num).toDouble();
//       }
//     }

//     setState(() {
//       totalincome = income;
//       totalexpense = expense;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         centerTitle: true,
//         foregroundColor: Colors.white,
//         title: Text(
//           "Transations",
//           style: GoogleFonts.aBeeZee(color: Colors.white, fontSize: 24),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(children: [_detailboard(context), transactionSection()]),
//       ),
//     );
//   }

//   Widget _detailboard(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.all(16),
//       height: MediaQuery.of(context).size.height * 0.3,
//       width: MediaQuery.of(context).size.width * 0.9,
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(30),
//         gradient: LinearGradient(
//           colors: [ColorContants.primaycolor, ColorContants.secondarycolor],
//         ),
//       ),
//       child: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
//             child: Container(
//               decoration: BoxDecoration(
//                 color: const Color(0xFFFFB1B1),
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () {
//                         setState(() {
//                           isExpenseSelected = true;
//                         });
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         decoration: BoxDecoration(
//                           color: isExpenseSelected
//                               ? const Color(0xFFD44848)
//                               : Colors.transparent,
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                         child: const Text(
//                           'Expense',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),

//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () {
//                         setState(() {
//                           isExpenseSelected = false;
//                         });
//                       },
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(vertical: 16),
//                         decoration: BoxDecoration(
//                           color: !isExpenseSelected
//                               ? const Color(0xFFD44848)
//                               : Colors.transparent,
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                         child: const Text(
//                           'Income',
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Text(
//             DateFormat('MMMM yyyy').format(DateTime.now()),
//             style: GoogleFonts.aBeeZee(color: Colors.white, fontSize: 20),
//           ),
//           SizedBox(height: 30),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//             children: [
//               Column(
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   Row(
//                     spacing: 4,
//                     children: [
//                       Icon(Icons.circle, color: Colors.white),
//                       Text(
//                         "spent",
//                         style: GoogleFonts.aBeeZee(
//                           color: Colors.white,
//                           fontSize: 20,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Text(
//                     "\$ ${totalexpense?.toString() ?? "0:00"}",
//                     style: GoogleFonts.aBeeZee(
//                       color: Colors.white,
//                       fontSize: 20,
//                     ),
//                   ),
//                 ],
//               ),
//               Column(
//                 children: [
//                   Row(
//                     spacing: 4,
//                     children: [
//                       Icon(Icons.circle, color: Colors.white),
//                       Text(
//                         "Earned",
//                         style: GoogleFonts.aBeeZee(
//                           color: Colors.white,
//                           fontSize: 20,
//                         ),
//                       ),
//                     ],
//                   ),
//                   Text(
//                     "\$ ${totalincome?.toString() ?? "0:00"}",
//                     style: GoogleFonts.aBeeZee(
//                       color: Colors.white,
//                       fontSize: 20,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget transactionSection() {
//     final filtered = filteredTransactions();

//     return filtered.isEmpty
//         ? Padding(
//             padding: EdgeInsets.only(top: 60),
//             child: Text(
//               "No transactions found",
//               style: TextStyle(color: Colors.white70, fontSize: 16),
//             ),
//           )
//         : ListView.builder(
//             shrinkWrap: true,
//             physics: NeverScrollableScrollPhysics(),
//             itemCount: filtered.length,
//             itemBuilder: (context, index) {
//               final transaction = filtered[index];
//               final icon =
//                   categoryIcons[transaction['title']] ?? Icons.category;

//               final isExpense =
//                   transaction['type'].toString().toLowerCase() == "expense";
//               return Container(
//                 margin: EdgeInsets.only(bottom: 10, left: 21, right: 21),
//                 height: 77,
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(30),
//                   gradient: LinearGradient(
//                     colors: [
//                       ColorContants.primaycolor,
//                       ColorContants.secondarycolor,
//                     ],
//                   ),
//                 ),
//                 child: ListTile(
//                   contentPadding: EdgeInsets.only(left: 15, top: 4, right: 15),
//                   leading: Container(
//                     height: 60,
//                     width: 50,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Colors.white),
//                       shape: BoxShape.circle,
//                       color: Colors.black,
//                     ),
//                     child: Icon(icon, color: Colors.white),
//                   ),
//                   subtitle: Text(
//                     transaction['note'] ?? '',
//                     style: GoogleFonts.nunitoSans(
//                       color: Colors.white,
//                       fontSize: 16,
//                     ),
//                   ),
//                   trailing: Text(
//                     "\$ ${transaction['amount'] ?? 0}",
//                     style: GoogleFonts.aBeeZee(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   title: Row(
//                     children: [
//                       Text(
//                         transaction['title'] ?? 'Unknown',
//                         style: GoogleFonts.nunitoSans(
//                           color: Colors.white,
//                           fontSize: 16,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                       Icon(
//                         isExpense ? Icons.arrow_downward : Icons.arrow_upward,
//                         color: isExpense
//                             ? Colors.redAccent
//                             : Colors.greenAccent,
//                         size: 18,
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//   }
// }
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:expense_tracker/service/database_helper.dart';

class Transationpage extends StatefulWidget {
  const Transationpage({super.key});

  @override
  State<Transationpage> createState() => _TransationpageState();
}

class _TransationpageState extends State<Transationpage> {
  List<Map<String, dynamic>> allTransactions = [];
  final DatabaseHelper dbhelper = DatabaseHelper();
  bool isExpenseSelected = true;

  final Map<String, IconData> categoryIcons = {
    'Food': Icons.restaurant,
    'Transport': Icons.directions_bus,
    'Shopping': Icons.shopping_bag,
    'Entertainment': Icons.movie,
    'Salary': Icons.payments,
    'Rent': Icons.home,
    'Bills': Icons.receipt_long,
    'Travel': Icons.flight_takeoff,
    'Health': Icons.health_and_safety,
    'Others': Icons.category,
  };

  double? totalincome;
  double? totalexpense;

  @override
  void initState() {
    super.initState();
    loadtransations();
  }

  Future<void> loadtransations() async {
    final data = await dbhelper.getTransations();
    setState(() {
      allTransactions = data;
    });
    await calculateTotals();
  }

  List<Map<String, dynamic>> filteredTransactions() {
    if (isExpenseSelected) {
      return allTransactions
          .where((element) => element['type'] == "expense")
          .toList();
    } else {
      return allTransactions
          .where((element) => element['type'] == "income")
          .toList();
    }
  }

  Future<void> calculateTotals() async {
    final db = await dbhelper.database;
    final transactions = await db.query('transactions');

    double income = 0;
    double expense = 0;

    for (var row in transactions) {
      if (row['type'] == 'income') {
        income += (row['amount'] as num).toDouble();
      } else if (row['type'] == 'expense') {
        expense += (row['amount'] as num).toDouble();
      }
    }

    setState(() {
      totalincome = income;
      totalexpense = expense;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0a0e21),
      appBar: AppBar(
        backgroundColor: Color(0xFF0A3D62),
        centerTitle: true,
        foregroundColor: Colors.white,
        title: Text(
          "Transactions",
          style: GoogleFonts.aBeeZee(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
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
        child: SingleChildScrollView(
          child: Column(
            children: [_detailboard(context), transactionSection()],
          ),
        ),
      ),
    );
  }

  Widget _detailboard(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16),
      height: MediaQuery.of(context).size.height * 0.3,
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white),
        borderRadius: BorderRadius.circular(30),
        gradient: LinearGradient(
          colors: [Colors.blue.shade800, Colors.lightBlueAccent.shade100],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isExpenseSelected = true;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: isExpenseSelected
                              ? Colors.greenAccent.withOpacity(0.6)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Text(
                          'Expense',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isExpenseSelected = false;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: !isExpenseSelected
                              ? Colors.greenAccent.withOpacity(0.6)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Text(
                          'Income',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Text(
            DateFormat('MMMM yyyy').format(DateTime.now()),
            style: GoogleFonts.aBeeZee(color: Colors.white, fontSize: 20),
          ),
          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.arrow_downward, color: Colors.white),
                      const SizedBox(width: 5),
                      Text(
                        "Spent",
                        style: GoogleFonts.aBeeZee(
                          color: Colors.white,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "\$ ${totalexpense?.toString() ?? "0.00"}",
                    style: GoogleFonts.aBeeZee(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.arrow_upward, color: Colors.white),
                      const SizedBox(width: 5),
                      Text(
                        "Earned",
                        style: GoogleFonts.aBeeZee(
                          color: Colors.white,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "\$ ${totalincome?.toString() ?? "0.00"}",
                    style: GoogleFonts.aBeeZee(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget transactionSection() {
    final filtered = filteredTransactions();

    return filtered.isEmpty
        ? Padding(
            padding: const EdgeInsets.only(top: 60),
            child: Column(
              children: [
                Lottie.asset(
                  'assets/lottie/money.json', // your empty state animation
                  width: 180,
                  height: 180,
                ),
                const SizedBox(height: 16),
                Text(
                  "No transactions found",
                  style: GoogleFonts.nunitoSans(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          )
        : ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final transaction = filtered[index];
              final icon =
                  categoryIcons[transaction['title']] ?? Icons.category;
              final isExpense =
                  transaction['type'].toString().toLowerCase() == "expense";

              return Container(
                margin: const EdgeInsets.only(bottom: 10, left: 21, right: 21),
                height: 77,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(30),
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade800, Colors.blueAccent.shade400],
                  ),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.only(
                    left: 15,
                    top: 4,
                    right: 15,
                  ),
                  leading: Container(
                    height: 60,
                    width: 50,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white),
                      shape: BoxShape.circle,
                      color: Colors.black,
                    ),
                    child: Icon(icon, color: Colors.white),
                  ),
                  subtitle: Text(
                    transaction['note'] ?? '',
                    style: GoogleFonts.nunitoSans(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                  trailing: Text(
                    "\$ ${transaction['amount'] ?? 0}",
                    style: GoogleFonts.aBeeZee(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  title: Row(
                    children: [
                      Text(
                        transaction['title'] ?? 'Unknown',
                        style: GoogleFonts.nunitoSans(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Icon(
                        isExpense ? Icons.arrow_downward : Icons.arrow_upward,
                        color: isExpense
                            ? Colors.redAccent
                            : Colors.greenAccent,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              );
            },
          );
  }
}
