import 'package:flutter/material.dart';
import '../models/claim_model.dart';
import '../services/mock_claims_service.dart';

class ClaimsProvider with ChangeNotifier {
  final MockClaimsService _claimsService = MockClaimsService();
  List<ClaimModel> _claims = [];
  bool _isLoading = false;
  String? _error;

  List<ClaimModel> get claims => _claims;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchClaims(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _claims = await _claimsService.getUserClaims(userId);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> submitClaim(ClaimModel claim) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _claimsService.submitClaim(claim);
      // Wait to fetch fresh list, but for now just prepend locally
      _claims.insert(0, claim);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
