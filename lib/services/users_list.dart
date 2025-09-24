// lib/screens/user_list_screen.dart
import 'package:flutter/material.dart';

// Le type d'utilisateur à afficher (pour réutiliser cet écran)
enum UserType { client, commercial }

class UserListScreen extends StatefulWidget {
  final UserType userType;
  final String? productId; // Optionnel, pour filtrer par produit

  const UserListScreen({
    super.key,
    required this.userType,
    this.productId,
  });

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  bool _isLoading = true;
  List<dynamic> _users = []; // La liste des utilisateurs sera chargée ici

  @override
  void initState() {
    super.initState();
    _fetchUsers();
  }

  Future<void> _fetchUsers() async {
    // C'est ici que vous ferez votre appel au backend
    // Pour l'instant, simulons un chargement
    await Future.delayed(const Duration(seconds: 2));

    // TODO: Remplacer ces données fictives par un véritable appel API
    setState(() {
      _users = widget.userType == UserType.client
          ? [{'id': '1', 'name': 'Jean Dupont', 'email': 'jean.d@email.com'}, {'id': '2', 'name': 'Aïcha Koné', 'email': 'aicha.k@email.com'}]
          : [{'id': '10', 'name': 'Paul Yao', 'matricule': 'CM-001'}, {'id': '11', 'name': 'Fatou Bamba', 'matricule': 'CM-002'}];
      _isLoading = false;
    });
  }

  String get _pageTitle {
    if (widget.productId != null) {
      return 'Clients pour le produit ${widget.productId}';
    }
    return widget.userType == UserType.client ? 'Liste des Clients' : 'Liste des Commerciaux';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_pageTitle),
        backgroundColor: const Color(0xFF2C3E50),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: _users.length,
              itemBuilder: (context, index) {
                final user = _users[index];
                return ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.person)),
                  title: Text(user['name']),
                  subtitle: Text(user['email'] ?? user['matricule']),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    // TODO: Naviguer vers l'écran de modification/détail de l'utilisateur
                  },
                );
              },
            ),
    );
  }
}