import 'package:flutter/material.dart';

class AdminHome extends StatefulWidget {
  const AdminHome({super.key});

  @override
  State<AdminHome> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminHome> {
  
  final Color primaryColor = const Color(0xFF2C3E50); 
  final Color secondaryColor = const Color(0xFF16A085); 
  final Color backgroundColor = const Color(0xFFECF0F1); 
  final Color cardColor = Colors.white;
  final Color textColor = const Color(0xFF34495E); 
  final Color subtleTextColor = const Color(0xFF7F8C8D); 

  bool _showSubscriptionDetails = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: cardColor,
        elevation: 2.0,
        shadowColor: Colors.black.withOpacity(0.1),
        title: Text(
          'Admin',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: primaryColor,
          ),
        ),
        iconTheme: IconThemeData(color: primaryColor),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CACI VIE',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
            const SizedBox(height: 8),
            
            const SizedBox(height: 24),

            
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildStatCard('Clients', '125', Icons.people_outline, primaryColor),
                _buildStatCard('Commerciaux', '12', Icons.work_outline, secondaryColor),
              ],
            ),
            const SizedBox(height: 16),

            
            _buildSubscriptionCard(),
            
            
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: _showSubscriptionDetails ? _buildSubscriptionDetails() : const SizedBox.shrink(),
            ),

            const SizedBox(height: 32),

            
            Text(
              'Actions de Gestion',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textColor),
            ),
            const SizedBox(height: 16),
            _buildManagementCard(
              title: 'Gérer les Clients',
              icon: Icons.people,
              color: primaryColor,
            ),
            const SizedBox(height: 16),
            _buildManagementCard(
              title: 'Gérer les Commerciaux',
              icon: Icons.work,
              color: secondaryColor,
            ),
          ],
        ),
      ),
    );
  }

  // Widget pour une carte de statistique
  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color, size: 28),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
              Text(title, style: TextStyle(fontSize: 14, color: subtleTextColor)),
            ],
          ),
        ],
      ),
    );
  }

  // Widget pour la carte de souscriptions
  Widget _buildSubscriptionCard() {
    return InkWell(
      onTap: () => setState(() => _showSubscriptionDetails = !_showSubscriptionDetails),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.receipt_long_outlined, color: primaryColor, size: 32),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Total Souscriptions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor)),
                Text('87 au total', style: TextStyle(color: subtleTextColor)),
              ],
            ),
            const Spacer(),
            Icon(
              _showSubscriptionDetails ? Icons.expand_less : Icons.expand_more,
              color: subtleTextColor,
            ),
          ],
        ),
      ),
    );
  }

  // Widget pour les détails des souscriptions par produit
  Widget _buildSubscriptionDetails() {
    final Map<String, int> productSubscriptions = {
      'Coris Étude': 45, 'Coris Retraite': 22, 'Coris Epargne': 15, 'Coris Solidarite': 5,
    };

    return Container(
      margin: const EdgeInsets.only(top: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
      ),
      child: Column(
        children: productSubscriptions.entries.map((entry) {
          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                //  Logique pour voir les clients par produit
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Affichage de la liste pour ${entry.key}...')),
                );
                //  Naviguer vers un nouvel écran avec la liste des clients pour `entry.key`
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                child: Row(
                  children: [
                    Text(entry.key, style: TextStyle(color: textColor, fontWeight: FontWeight.w500)),
                    const Spacer(),
                    Text('${entry.value}', style: TextStyle(color: subtleTextColor, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 8),
                    Icon(Icons.arrow_forward_ios, size: 14, color: subtleTextColor),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  // NOUVEAU: Widget pour les cartes de gestion avec menu déroulant
  Widget _buildManagementCard({required String title, required IconData icon, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 16),
          Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor)),
          const Spacer(),
          PopupMenuButton<String>(
            onSelected: (value) {
              // TODO: Implémenter la navigation ou l'action basée sur la sélection
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Action: $value pour $title')),
              );
            },
            icon: Icon(Icons.more_vert, color: subtleTextColor),
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(value: 'voir_liste', child: Text('Voir la liste')),
              const PopupMenuItem<String>(value: 'ajouter', child: Text('Ajouter un nouveau')),
              const PopupMenuItem<String>(value: 'gerer', child: Text('Gérer les profils')),
            ],
          ),
        ],
      ),
    );
  }
}