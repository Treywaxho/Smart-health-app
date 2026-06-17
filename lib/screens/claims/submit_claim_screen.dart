import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/claim_model.dart';
import '../../providers/claims_provider.dart';
import '../../providers/auth_provider.dart';

class SubmitClaimScreen extends StatefulWidget {
  @override
  _SubmitClaimScreenState createState() => _SubmitClaimScreenState();
}

class _SubmitClaimScreenState extends State<SubmitClaimScreen> {
  final _amountController = TextEditingController();
  final _descController = TextEditingController();
  String _selectedType = 'General Consultation';
  bool _documentAttached = false;

  final List<String> _claimTypes = [
    'General Consultation',
    'Dental Checkup',
    'Pharmacy',
    'Optometry',
    'Specialist Visit'
  ];

  @override
  Widget build(BuildContext context) {
    final claimsProvider = Provider.of<ClaimsProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Submit New Claim')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<String>(
              value: _selectedType,
              decoration: InputDecoration(labelText: 'Claim Type', border: OutlineInputBorder()),
              items: _claimTypes.map((type) {
                return DropdownMenuItem(value: type, child: Text(type));
              }).toList(),
              onChanged: (val) {
                setState(() {
                  _selectedType = val!;
                });
              },
            ),
            SizedBox(height: 16),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: 'Amount (\$)', border: OutlineInputBorder()),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _descController,
              maxLines: 3,
              decoration: InputDecoration(labelText: 'Description', border: OutlineInputBorder()),
            ),
            SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: () {
                // Mock picking a file
                setState(() {
                  _documentAttached = true;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Document mocked as attached!')),
                );
              },
              icon: Icon(_documentAttached ? Icons.check_circle : Icons.upload_file),
              label: Text(_documentAttached ? 'Medical Invoice (receipt.pdf)' : 'Upload Supporting Document'),
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.all(16),
                foregroundColor: _documentAttached ? Colors.green : Colors.blue,
              ),
            ),
            SizedBox(height: 32),
            if (claimsProvider.isLoading)
              Center(child: CircularProgressIndicator())
            else
              ElevatedButton(
                onPressed: () async {
                  if (_amountController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Please enter an amount')),
                    );
                    return;
                  }

                  final user = Provider.of<AuthProvider>(context, listen: false).user;
                  if (user == null) return;

                  final claim = ClaimModel(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    userId: user.id,
                    type: _selectedType,
                    amount: double.tryParse(_amountController.text) ?? 0.0,
                    description: _descController.text,
                    dateSubmitted: DateTime.now(),
                    status: 'Pending',
                  );

                  final success = await claimsProvider.submitClaim(claim);
                  if (success) {
                    Navigator.pop(context); // Go back to claims list
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(claimsProvider.error ?? 'Failed to submit claim')),
                    );
                  }
                },
                child: Text('Submit Claim', style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(padding: EdgeInsets.all(16)),
              )
          ],
        ),
      ),
    );
  }
}
