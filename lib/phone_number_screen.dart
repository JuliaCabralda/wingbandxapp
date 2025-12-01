import 'package:flutter/material.dart';
import 'otp_screen.dart';


class PhoneNumberScreen extends StatefulWidget {
  const PhoneNumberScreen({super.key});

  @override
  State<PhoneNumberScreen> createState() => _PhoneNumberScreenState();
}

class _PhoneNumberScreenState extends State<PhoneNumberScreen> {
  // controller for the text field
  final TextEditingController _phoneController = TextEditingController();

  // selected country code (for dropdown)
  String _selectedCode = '+1'; // you can change default to +63 later

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // back arrow will appear automatically and pop the screen
        automaticallyImplyLeading: true,
        elevation: 0,
        title: const Text(
          'Create Account',
          style: TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: false, // matches Figma (left aligned)
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 32),

            // LABEL: Enter your Phone Number
            const Text(
              'Enter your Phone Number',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 8),

            // 🔢 COUNTRY CODE + PHONE INPUT
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: Row(
                children: [
                  // COUNTRY CODE DROPDOWN
                  DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedCode,
                      items: const [
                        DropdownMenuItem(
                          value: '+1',
                          child: Text('+1'),
                        ),
                        DropdownMenuItem(
                          value: '+63',
                          child: Text('+63'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value == null) return;
                        setState(() {
                          _selectedCode = value;
                        });
                      },
                    ),
                  ),

                  // vertical divider
                  Container(
                    height: 24,
                    width: 1,
                    color: Colors.grey.shade400,
                  ),

                  const SizedBox(width: 8),

                  // PHONE NUMBER FIELD
                  Expanded(
                    child: TextField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Enter Phone Number',
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // SEND CODE BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final fullNumber = '$_selectedCode ${_phoneController.text}';

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OtpScreen(phoneNumber: fullNumber),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD0D0D0), // grey like Figma
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Send Code',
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
    );
  }
}
