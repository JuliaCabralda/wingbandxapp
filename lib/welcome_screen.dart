import 'package:flutter/material.dart';
import 'phone_number_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 🎨 Colors – you can tweak these anytime
    final Color buttonColor = const Color(0xFFD0D0D0); // light gray
    final Color textColor = const Color(0xFF4B4B4B);   // dark gray

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🖼 IMAGE PLACEHOLDER
                Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F0F0),
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Icon(
                    Icons.image_outlined,
                    size: 64,
                    color: Colors.grey[500],
                  ),
                ),

                const SizedBox(height: 32),

                // 📝 TITLE TEXT
                Text(
                  'Smart Tracking for Gamefowl',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),

                const SizedBox(height: 32),

                // 🔘 BUTTONS WRAPPER
                SizedBox(
                  width: 260, // fixed width like your Figma
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // PHONE BUTTON
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const PhoneNumberScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: buttonColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              vertical: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Continue with Phone Number',
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // 🌐 GOOGLE BUTTON  (updated)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            // TODO: implement Google Sign-In with Firebase later
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: buttonColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              vertical: 14,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            elevation: 0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              // temporary Google-style icon
                              Icon(
                                Icons.g_mobiledata, // replace with real Google logo asset later
                                size: 24,
                              ),
                              SizedBox(width: 6),
                              Text(
                                'Continue with Google',
                                style: TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // 🔗 "Already have an account? Log in"
                GestureDetector(
                  onTap: () {
                    // TODO: navigate to Login screen
                  },
                  child: Text.rich(
                    TextSpan(
                      text: 'Already have an account? ',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 13,
                      ),
                      children: const [
                        TextSpan(
                          text: 'Log in',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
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
