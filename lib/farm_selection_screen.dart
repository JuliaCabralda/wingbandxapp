import 'package:flutter/material.dart';
// we have now
import 'create_farm_screen.dart';
import 'join_farm_screen.dart';

class FarmSelectionScreen extends StatelessWidget {
  const FarmSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color cardColor = const Color(0xFFF3F3F3); // light grey card
    final Color iconBgColor = const Color(0xFFD0D0D0); // icon square
    final Color textColor = const Color(0xFF4B4B4B);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 40),

                  // 🖼 top image placeholder
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F0F0),
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: Icon(
                      Icons.image_outlined,
                      size: 52,
                      color: Colors.grey[500],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // 👋 welcome text
                  Text(
                    'Welcome to WingBandX',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 32),

                  // =============================
                  // CARD 1 – Create New Farm
                  // =============================
                  _FarmActionCard(
                    backgroundColor: cardColor,
                    iconBackground: iconBgColor,
                    icon: Icons.add,
                    title: 'Create New Farm',
                    subtitle:
                    'Start your own game farm and manage your flock',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CreateFarmScreen(),
                        ),
                      );
                    },

                  ),

                  const SizedBox(height: 16),

                  // =============================
                  // CARD 2 – Join Existing Farm
                  // =============================
                  _FarmActionCard(
                    backgroundColor: cardColor,
                    iconBackground: iconBgColor,
                    icon: Icons.group,
                    title: 'Join Existing Farm',
                    subtitle: 'Join a farm with an invitation code',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const JoinFarmScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small reusable widget for each big card
class _FarmActionCard extends StatelessWidget {
  final Color backgroundColor;
  final Color iconBackground;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _FarmActionCard({
    required this.backgroundColor,
    required this.iconBackground,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            // left icon box
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                size: 30,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 16),

            // texts
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
