// lib/features/contrats/presentation/widgets/contrat_empty_state.dart
import 'package:flutter/material.dart';

class ContratEmptyState extends StatelessWidget {
  final VoidCallback onCreateNew;

  const ContratEmptyState({Key? key, required this.onCreateNew}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Color(0xFF002B6B).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.description_outlined,
                size: 60,
                color: Color(0xFF002B6B).withOpacity(0.6),
              ),
            ),
            SizedBox(height: 24),
            Text(
              'Aucun contrat trouvé',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF002B6B),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12),
            Text(
              'Vous n\'avez pas encore de contrats d\'assurance.\nCommencez dès maintenant votre première souscription.',
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFF64748B),
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 32),
            
            ElevatedButton.icon(
              onPressed: onCreateNew,
              icon: Icon(Icons.add_circle_outline, size: 24),
              label: Text('Nouvelle souscription'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF002B6B),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
            ),
            
            SizedBox(height: 16),
            
            OutlinedButton.icon(
              onPressed: () {
                // TODO: Naviguer vers les propositions
              },
              icon: Icon(Icons.folder_open, size: 20),
              label: Text('Voir mes propositions'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Color(0xFF002B6B),
                side: BorderSide(color: Color(0xFF002B6B)),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}