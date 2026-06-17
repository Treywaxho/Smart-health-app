class ClaimModel {
  final String id;
  final String userId;
  final String type;
  final double amount;
  final String description;
  final DateTime dateSubmitted;
  final String status; // Pending, Approved, Rejected

  ClaimModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.amount,
    required this.description,
    required this.dateSubmitted,
    this.status = 'Pending',
  });
}
