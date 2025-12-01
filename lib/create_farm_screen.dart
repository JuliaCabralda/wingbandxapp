import 'package:flutter/material.dart';

class CreateFarmScreen extends StatefulWidget {
  const CreateFarmScreen({super.key});

  @override
  State<CreateFarmScreen> createState() => _CreateFarmScreenState();
}

class _CreateFarmScreenState extends State<CreateFarmScreen> {
  // 🔑 Form key for validation
  final _formKey = GlobalKey<FormState>();

  // 📝 Controllers for each field
  final TextEditingController _farmNameController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  // ✅ Checkbox state
  bool _isPrimaryFarm = true; // default: checked (you can set false if you want)

  @override
  void dispose() {
    // clean up controllers when screen is destroyed
    _farmNameController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color buttonColor = const Color(0xFFD0D0D0); // same grey as other screens
    final Color labelColor = const Color(0xFF4B4B4B);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Create a Farm',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: false, // keeps title aligned more to the left like your Figma
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),

                // 🟩 FARM NAME
                Text(
                  'Farm Name',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: labelColor,
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _farmNameController,
                  decoration: InputDecoration(
                    hintText: 'Enter farm name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a farm name';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // 📍 LOCATION
                Text(
                  'Location',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: labelColor,
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _locationController,
                  decoration: InputDecoration(
                    hintText: 'City / Province / Country',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // 📝 DESCRIPTION
                Text(
                  'Description',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: labelColor,
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'Optional notes about this farm',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 12,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // ☑️ SET AS PRIMARY FARM
                Row(
                  children: [
                    Checkbox(
                      value: _isPrimaryFarm,
                      onChanged: (value) {
                        setState(() {
                          _isPrimaryFarm = value ?? false;
                        });
                      },
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'Set as primary farm',
                      style: TextStyle(fontSize: 13),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // 🚜 CREATE FARM BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      // 1️⃣ Validate form
                      if (_formKey.currentState!.validate()) {
                        // 2️⃣ (Later) send to backend / Firebase
                        debugPrint('Farm Name: ${_farmNameController.text}');
                        debugPrint('Location: ${_locationController.text}');
                        debugPrint('Description: ${_descriptionController.text}');
                        debugPrint('Is primary farm: $_isPrimaryFarm');

                        // 3️⃣ Show temporary confirmation
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Farm created (UI only).'),
                          ),
                        );

                        // 4️⃣ Go back to previous screen (Farm selection)
                        Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Create Farm',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
