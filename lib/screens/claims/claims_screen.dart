import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/claims_provider.dart';
import '../../providers/auth_provider.dart';
import 'submit_claim_screen.dart';

class ClaimsScreen extends StatefulWidget {
  @override
  _ClaimsScreenState createState() => _ClaimsScreenState();
}

class _ClaimsScreenState extends State<ClaimsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = Provider.of<AuthProvider>(context, listen: false).user;
      if (user != null) {
        Provider.of<ClaimsProvider>(context, listen: false).fetchClaims(user.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final claimsProvider = Provider.of<ClaimsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('My Claims'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SubmitClaimScreen()),
              );
            },
          )
        ],
      ),
      body: claimsProvider.isLoading
          ? Center(child: CircularProgressIndicator())
          : claimsProvider.claims.isEmpty
              ? Center(child: Text('No claims found.'))
              : ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: claimsProvider.claims.length,
                  itemBuilder: (context, index) {
                    final claim = claimsProvider.claims[index];
                    final dateString = DateFormat('MMM dd, yyyy').format(claim.dateSubmitted);
                    
                    Color statusColor = Colors.grey;
                    if (claim.status == 'Approved') statusColor = Colors.green;
                    if (claim.status == 'Pending') statusColor = Colors.orange;
                    if (claim.status == 'Rejected') statusColor = Colors.red;

                    return Card(
                      elevation: 2,
                      margin: EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: statusColor.withOpacity(0.2),
                          child: Icon(Icons.receipt, color: statusColor),
                        ),
                        title: Text(claim.type, style: TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text('$dateString \n\$${claim.amount.toStringAsFixed(2)}'),
                        isThreeLine: true,
                        trailing: Chip(
                          label: Text(claim.status, style: TextStyle(color: Colors.white, fontSize: 12)),
                          backgroundColor: statusColor,
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}

