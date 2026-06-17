import '../models/claim_model.dart';

class MockClaimsService {
  final List<ClaimModel> _claims = [
    ClaimModel(
      id: 'c1',
      userId: '1',
      type: 'General Consultation',
      amount: 50.0,
      description: 'Visit to Dr. Smith for flu symptoms',
      dateSubmitted: DateTime.now().subtract(Duration(days: 5)),
      status: 'Approved',
    ),
    ClaimModel(
      id: 'c2',
      userId: '1',
      type: 'Dental Checkup',
      amount: 120.0,
      description: 'Routine cleaning and X-Rays',
      dateSubmitted: DateTime.now().subtract(Duration(days: 15)),
      status: 'Pending',
    ),
  ];

  Future<List<ClaimModel>> getUserClaims(String userId) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network
    return _claims.where((claim) => claim.userId == userId).toList();
  }

  Future<ClaimModel> submitClaim(ClaimModel claim) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate upload delay
    _claims.insert(0, claim);
    return claim;
  }
}
