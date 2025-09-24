import 'package:flutter/material.dart';

class SouscriptionPretsScolairePage extends StatefulWidget {
  const SouscriptionPretsScolairePage({Key? key}) : super(key: key);

  @override
  State<SouscriptionPretsScolairePage> createState() => _SouscriptionPretsScolairePageState();
}

class _SouscriptionPretsScolairePageState extends State<SouscriptionPretsScolairePage> {
  static const Color bleuCoris = Color(0xFF002B6B);
  static const Color rougeCoris = Color(0xFFE30613);
  static const Color fondGris = Color(0xFFF0F4F8);

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _montantPretController = TextEditingController();
  final TextEditingController _dureeRemboursementController = TextEditingController();
  final TextEditingController _nomCompletEmprunteurController = TextEditingController();
  final TextEditingController _contactEmprunteurController = TextEditingController();
  final TextEditingController _emailEmprunteurController = TextEditingController();
  final TextEditingController _adresseEmprunteurController = TextEditingController();
  final TextEditingController _urgenceNomController = TextEditingController();
  final TextEditingController _urgenceContactController = TextEditingController();
  final TextEditingController _urgenceLienController = TextEditingController();

  @override
  void dispose() {
    _montantPretController.dispose();
    _dureeRemboursementController.dispose();
    _nomCompletEmprunteurController.dispose();
    _contactEmprunteurController.dispose();
    _emailEmprunteurController.dispose();
    _adresseEmprunteurController.dispose();
    _urgenceNomController.dispose();
    _urgenceContactController.dispose();
    _urgenceLienController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Données de souscription
     
      
      // TODO: Envoyer les données au backend
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Demande de prêt scolaire envoyée !'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: fondGris,
      appBar: AppBar(
        backgroundColor: bleuCoris,
        title: const Text('Souscription PRÊTS SCOLAIRES'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Détails du prêt',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: bleuCoris,
                ),
              ),
              const SizedBox(height: 15),
              _buildTextFormField(
                controller: _montantPretController,
                label: 'Montant du prêt souhaité',
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer le montant du prêt';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              _buildTextFormField(
                controller: _dureeRemboursementController,
                label: 'Durée de remboursement (en mois)',
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer la durée de remboursement';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),

              const Text(
                'Informations de l\'emprunteur',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: bleuCoris,
                ),
              ),
              const SizedBox(height: 15),
              _buildTextFormField(
                controller: _nomCompletEmprunteurController,
                label: 'Nom complet',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre nom complet';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              _buildTextFormField(
                controller: _contactEmprunteurController,
                label: 'Numéro de contact',
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre numéro de contact';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              _buildTextFormField(
                controller: _emailEmprunteurController,
                label: 'Adresse e-mail',
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre adresse e-mail';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              _buildTextFormField(
                controller: _adresseEmprunteurController,
                label: 'Adresse de résidence',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer votre adresse de résidence';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 30),

              const Text(
                'Personne à contacter en cas d\'urgence',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: bleuCoris,
                ),
              ),
              const SizedBox(height: 15),
              _buildUrgenceForm(),
              const SizedBox(height: 30),

              Center(
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: rougeCoris,
                    padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  child: const Text('Soumettre la souscription'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUrgenceForm() {
    return Column(
      children: [
        _buildTextFormField(
          controller: _urgenceNomController,
          label: 'Nom de la personne d\'urgence',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Veuillez entrer le nom';
            }
            return null;
          },
        ),
        const SizedBox(height: 15),
        _buildTextFormField(
          controller: _urgenceContactController,
          label: 'Contact de la personne d\'urgence',
          keyboardType: TextInputType.phone,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Veuillez entrer le contact';
            }
            return null;
          },
        ),
        const SizedBox(height: 15),
        _buildTextFormField(
          controller: _urgenceLienController,
          label: 'Lien de parenté',
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Veuillez entrer le lien de parenté';
            }
            return null;
          },
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: bleuCoris),
      fillColor: Colors.white,
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: bleuCoris, width: 2),
      ),
    );
  }

  Widget _buildTextFormField({
    required TextEditingController controller,
    required String label,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: bleuCoris),
        fillColor: Colors.white,
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: bleuCoris, width: 2),
        ),
      ),
      validator: validator,
    );
  }
}