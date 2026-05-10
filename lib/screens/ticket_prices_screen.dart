import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TicketPricesScreen extends StatelessWidget {
  const TicketPricesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppTheme.backgroundLight,
        appBar: AppBar(
          title: const Text('أسعار التذاكر', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26)),
          backgroundColor: AppTheme.successGreen,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              _buildTicketCard(
                stations: 'من محطة واحدة حتى ٩ محطات',
                price: '٨',
                color: Colors.amber.shade700,
                icon: Icons.looks_one_rounded,
              ),
              const SizedBox(height: 16),
              _buildTicketCard(
                stations: 'من ١٠ محطات حتى ١٦ محطة',
                price: '١٠',
                color: Colors.green.shade600,
                icon: Icons.looks_two_rounded,
              ),
              const SizedBox(height: 16),
              _buildTicketCard(
                stations: 'من ١٧ محطة حتى ٢٣ محطة',
                price: '١٥',
                color: Colors.blue.shade600,
                icon: Icons.looks_3_rounded,
              ),
              const SizedBox(height: 16),
              _buildTicketCard(
                stations: 'أكثر من ٢٣ محطة',
                price: '٢٠',
                color: Colors.purple.shade600,
                icon: Icons.looks_4_rounded,
              ),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.blue.withValues(alpha: 0.3)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline_rounded, color: Colors.blue, size: 36),
                    SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        'كبار السن (فوق 70 سنة) التذكرة مجانية، وفوق 60 سنة بنصف السعر.',
                        style: TextStyle(fontSize: 20, color: Colors.blue, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTicketCard({required String stations, required String price, required Color color, required IconData icon}) {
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
          Icon(icon, size: 48, color: color),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              stations,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Text(price, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                const SizedBox(width: 4),
                const Text('جنية', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
