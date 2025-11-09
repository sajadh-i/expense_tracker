import 'package:expense_tracker/core/constants/color_contants.dart';
import 'package:expense_tracker/core/constants/image_constants.dart';
import 'package:expense_tracker/model/transationalmodel.dart';
import 'package:expense_tracker/model/userdet_model.dart';
import 'package:expense_tracker/service/database_helper.dart';
import 'package:expense_tracker/view/add_expense.dart';
import 'package:expense_tracker/view/add_income.dart';
import 'package:expense_tracker/view/setting.dart';
import 'package:expense_tracker/view/transationpage.dart';
import 'package:expense_tracker/widget/customchart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_expandable_fab/flutter_expandable_fab.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:animate_do/animate_do.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  final DatabaseHelper dbhelper = DatabaseHelper();
  UserdetModel? user;
  List<Transational> transactions = [];
  double? totalincome;
  double? totalexpense;

  final Map<String, IconData> categoryIcons = {
    'food': Icons.restaurant,
    'transport': Icons.directions_bus,
    'shopping': Icons.shopping_bag,
    'entertainment': Icons.movie,
    'salary': Icons.payments,
    'rent': Icons.home,
    'bills': Icons.receipt_long,
    'travel': Icons.flight_takeoff,
    'health': Icons.health_and_safety,
    'others': Icons.category,
  };

  @override
  void initState() {
    super.initState();
    loaddata();
  }

  Future<void> loaddata() async {
    await dbhelper.initdb();
    await loaduserdata();
    await loadTransactions();
  }

  Future<void> loaduserdata() async {
    final prefs = await SharedPreferences.getInstance();
    final nickname = prefs.getString('nickname') ?? 'User';
    final savedBalance = prefs.getDouble('totalBalance') ?? 0.0;
    await dbhelper.initdb();
    List<Map<String, dynamic>> result = await dbhelper.getUsers();
    if (result.isNotEmpty) {
      setState(() {
        user = UserdetModel(
          id: result.first['id'],
          nickname: nickname,
          totalbalance: savedBalance,
          monthlyincome: result.first['monthly_income'],
        );
      });
    }
    await calculateTotals();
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
    double availableBalance = (user?.totalbalance ?? 0) + income - expense;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('totalBalance', availableBalance);
    if (user != null) {
      user!.totalbalance = availableBalance;

      await db.update(
        'user',
        {'total_balance': availableBalance},
        where: 'id = ?',
        whereArgs: [user!.id],
      );
    }
    setState(() {
      totalincome = income;
      totalexpense = expense;
      user?.totalbalance = availableBalance;
    });
  }

  Future<void> loadTransactions() async {
    await dbhelper.initdb();
    final result = await dbhelper.getTransations();

    setState(() {
      transactions = result
          .map((row) {
            return Transational(
              id: row['id'],
              title: row['title'],
              amount: (row['amount'] as num).toDouble(),
              type: row['type'],
              date: row['date'],
              note: row['note'] ?? '',
            );
          })
          .toList()
          .reversed
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: ExpandableFab.location,
      floatingActionButton: _floatingbutton(),
      backgroundColor: Colors.black,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFF0A3D62),
        title: Image.asset(ImageConstants.logoimage, height: 50, width: 50),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Setting()),
              ).then((value) {
                loaddata();
              });
            },
            icon: Icon(Icons.settings, color: Colors.white),
          ),
          SizedBox(width: 20),
        ],
      ),
      body: user == null
          ? Center(child: CircularProgressIndicator())
          : Container(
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
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FadeInDown(
                        duration: Duration(milliseconds: 700),
                        child: Text(
                          "Dashboard",
                          style: GoogleFonts.aBeeZee(
                            color: Colors.white,
                            fontSize: 24,
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      FadeInUp(
                        duration: Duration(milliseconds: 800),
                        child: _graphsection(),
                      ),
                      SizedBox(height: 18),
                      FadeInDown(
                        duration: Duration(milliseconds: 900),
                        child: Row(
                          children: [
                            Text(
                              "Recent transactions",
                              style: GoogleFonts.aBeeZee(
                                color: Colors.white,
                                fontSize: 24,
                              ),
                            ),
                            Spacer(),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Transationpage(),
                                  ),
                                );
                              },
                              child: CircleAvatar(
                                radius: 20,
                                backgroundColor: Colors.blue.shade700,
                                child: Icon(
                                  Icons.fullscreen,
                                  size: 30,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      FadeInUp(
                        duration: Duration(milliseconds: 1000),
                        child: transactionSection(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget transactionSection() {
    if (transactions.isEmpty) {
      return Center(
        child: Column(
          children: [
            SizedBox(height: 20),
            Lottie.asset('assets/lottie/money.json', height: 180),
            Text(
              "No transactions found",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: transactions.length <= 9 ? transactions.length : 9,
      itemBuilder: (context, index) {
        final t = transactions[index];
        final icon = categoryIcons[t.title] ?? Icons.category;

        return FadeInUp(
          duration: Duration(milliseconds: 500 + (index * 100)),
          child: Container(
            margin: EdgeInsets.only(bottom: 10),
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
              contentPadding: EdgeInsets.only(left: 15, top: 4, right: 15),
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
                t.date,
                style: GoogleFonts.nunitoSans(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
              trailing: Text(
                "${t.type == 'income' ? '+' : '-'} \$${t.amount}",
                style: GoogleFonts.aBeeZee(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              title: Row(
                children: [
                  Text(
                    t.title,
                    style: GoogleFonts.nunitoSans(
                      color: t.type == 'income'
                          ? Colors.greenAccent
                          : Colors.redAccent,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  t.type == 'income'
                      ? Icon(Icons.arrow_upward, color: Colors.greenAccent)
                      : Icon(Icons.arrow_downward, color: Colors.redAccent),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _graphsection() {
    return FadeInUp(
      duration: Duration(milliseconds: 700),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white),
          borderRadius: BorderRadius.circular(30),
          gradient: LinearGradient(
            colors: [Colors.blue.shade800, Colors.lightBlueAccent.shade100],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.blueAccent.withOpacity(0.4),
              blurRadius: 10,
              spreadRadius: 2,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          children: [
            _buildBalanceRow(
              icon: Icons.account_balance_wallet,
              title: 'Available balance',
              amount: user != null
                  ? "\$ ${user!.totalbalance.toStringAsFixed(2)}"
                  : "\$ 0.00",
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 180,
              child: Center(
                child: SimplePieChart(
                  income: totalincome ?? 0,
                  expense: totalexpense ?? 0,
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  icon: Icons.arrow_upward,
                  title: 'Spent',
                  amount: '\$ ${totalexpense?.toStringAsFixed(2) ?? "0.00"}',
                ),
                Container(
                  height: 40,
                  width: 1,
                  color: Colors.white.withOpacity(0.3),
                ),
                _buildStatItem(
                  icon: Icons.arrow_downward,
                  title: 'Earned',
                  amount: '\$ ${totalincome?.toStringAsFixed(2) ?? "0.00"}',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _floatingbutton() {
    return ExpandableFab(
      distance: 60,
      openButtonBuilder: RotateFloatingActionButtonBuilder(
        shape: CircleBorder(),
        child: Icon(Icons.close, size: 40, weight: 23),
        fabSize: ExpandableFabSize.regular,
        foregroundColor: Colors.blue,
        backgroundColor: Colors.white,
      ),
      closeButtonBuilder: DefaultFloatingActionButtonBuilder(
        foregroundColor: Colors.white,
        backgroundColor: Colors.blueAccent,
        shape: CircleBorder(),
        child: Icon(Icons.close),
        fabSize: ExpandableFabSize.small,
      ),
      children: [
        FloatingActionButton.small(
          backgroundColor: Colors.redAccent,
          foregroundColor: Colors.white,
          shape: CircleBorder(),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AddExpense()),
            ).then((value) {
              if (value == true) loaddata();
            });
          },
          child: const Icon(Icons.arrow_upward_rounded, size: 40),
        ),
        FloatingActionButton.small(
          backgroundColor: Colors.greenAccent,
          foregroundColor: Colors.white,
          shape: CircleBorder(),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AddIncome()),
            ).then((value) {
              if (value == true) loaddata();
            });
          },
          child: const Icon(Icons.arrow_downward, size: 40),
        ),
      ],
    );
  }

  Widget _buildBalanceRow({
    required IconData icon,
    required String title,
    required String amount,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 14,
              ),
            ),
            SizedBox(height: 4),
            Text(
              amount,
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String title,
    required String amount,
  }) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        SizedBox(height: 8),
        Text(
          title,
          style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 14),
        ),
        SizedBox(height: 4),
        Text(
          amount,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
