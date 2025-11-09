class UserdetModel {
  int? id;
  String nickname;
  double totalbalance;
  double monthlyincome;

  UserdetModel({
    this.id,
    required this.nickname,
    required this.totalbalance,
    required this.monthlyincome,
  });
  Map<String, dynamic> tomap() {
    return {
      "id": id,
      "nickname": nickname,
      "total_balance": totalbalance,
      "monthly_income": monthlyincome,
    };
  }
}
