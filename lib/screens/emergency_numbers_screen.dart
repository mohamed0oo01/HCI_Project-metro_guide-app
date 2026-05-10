import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class EmergencyNumbersScreen extends StatelessWidget {
  const EmergencyNumbersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppTheme.backgroundLight,
        appBar: AppBar(
          title: const Text('أرقام تهمك', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26)),
          backgroundColor: AppTheme.errorRed,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              _buildContactCard(
                title: 'شرطة النجدة',
                number: '122',
                icon: Icons.local_police_rounded,
                color: Colors.blue.shade900,
              ),
              const SizedBox(height: 16),
              _buildContactCard(
                title: 'الإسعاف',
                number: '123',
                icon: Icons.medical_services_rounded,
                color: Colors.red.shade600,
              ),
              const SizedBox(height: 16),
              _buildContactCard(
                title: 'شكاوى المترو (الخط الساخن)',
                number: '16048',
                icon: Icons.headset_mic_rounded,
                color: AppTheme.primaryBlue,
              ),
              const SizedBox(height: 16),
              _buildContactCard(
                title: 'واتس آب الشكاوى للمترو',
                number: '01221116048',
                icon: Icons.chat_rounded,
                color: Colors.green.shade600,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactCard({required String title, required String number, required IconData icon, required Color color}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 2),
        boxShadow: [BoxShadow(color: color.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 40, color: color),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(number, style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: color, letterSpacing: 2)),
              ],
            ),
          ),
          Icon(Icons.phone_forwarded_rounded, size: 36, color: color.withValues(alpha: 0.5)),
        ],
      ),
    );
  }
}
