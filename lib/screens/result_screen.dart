library;

import 'package:flutter/material.dart';
import '../logic/route_finder.dart';
import '../theme/app_theme.dart';
import '../widgets/route_map.dart';

class ResultScreen extends StatelessWidget {
  final RouteResult route;

  const ResultScreen({super.key, required this.route});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // Ensure RTL for Arabic
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          backgroundColor: AppTheme.backgroundLight,
          appBar: AppBar(
            title: const Text('تفاصيل الرحلة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26)),
            backgroundColor: AppTheme.primaryBlue,
            foregroundColor: Colors.white,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded, size: 32),
              onPressed: () => Navigator.pop(context),
              tooltip: 'رجوع',
            ),
            bottom: const TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white54,
              indicatorColor: AppTheme.accentYellow,
              indicatorWeight: 4,
              labelStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              tabs: [
                Tab(icon: Icon(Icons.list_alt_rounded, size: 28), text: 'الخطوات'),
                Tab(icon: Icon(Icons.map_rounded, size: 28), text: 'الخريطة'),
              ],
            ),
          ),
          body: SafeArea(
            child: TabBarView(
              children: [
                // Tab 1: Text Instructions
                _buildTextTab(context),
                // Tab 2: Visual Map
                _buildMapTab(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTheme.paddingLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildSummaryCard(),
          const SizedBox(height: 24),
          _buildInstructionsCard(),
          const SizedBox(height: 32),
          _buildBackButton(context),
        ],
      ),
    );
  }

  Widget _buildMapTab(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppTheme.paddingLarge),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          RouteMap(stationPath: route.stationPath),
          const SizedBox(height: 32),
          _buildBackButton(context),
        ],
      ),
    );
  }

  /// Summary card with total stations and interchange info
  Widget _buildSummaryCard() {
    int price = 8;
    if (route.totalStations > 23) {
      price = 20;
    } else if (route.totalStations > 16) {
      price = 15;
    } else if (route.totalStations > 9) {
      price = 10;
    }

    return Container(
      padding: const EdgeInsets.all(AppTheme.paddingMedium),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primaryBlue, AppTheme.primaryDark],
        ),
        borderRadius: BorderRadius.circular(AppTheme.borderRadiusLarge),
        boxShadow: AppTheme.buttonShadow,
      ),
      child: Row(
        children: [
          // Station count
          Expanded(
            child: Column(
              children: [
                const Icon(Icons.linear_scale_rounded, color: Colors.white, size: 36),
                const SizedBox(height: 8),
                Text(
                  '${route.totalStations}',
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                Text(
                  'محطة',
                  style: TextStyle(fontSize: 18, color: Colors.white.withValues(alpha: 0.9)),
                ),
              ],
            ),
          ),
          // Divider
          Container(width: 2, height: 60, color: Colors.white.withValues(alpha: 0.3)),
          // Interchange info
          Expanded(
            child: Column(
              children: [
                Icon(
                  route.hasInterchange ? Icons.sync_alt_rounded : Icons.arrow_forward_rounded,
                  color: Colors.white, size: 36,
                ),
                const SizedBox(height: 8),
                Text(
                  route.hasInterchange ? 'يوجد' : 'لا يوجد',
                  style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                Text(
                  'تبديل',
                  style: TextStyle(fontSize: 18, color: Colors.white.withValues(alpha: 0.9)),
                ),
              ],
            ),
          ),
          // Divider
          Container(width: 2, height: 60, color: Colors.white.withValues(alpha: 0.3)),
          // Ticket Price
          Expanded(
            child: Column(
              children: [
                const Icon(Icons.confirmation_num_rounded, color: AppTheme.accentYellow, size: 36),
                const SizedBox(height: 8),
                Text(
                  '$price',
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppTheme.accentYellow),
                ),
                Text(
                  'جنيهاً',
                  style: TextStyle(fontSize: 18, color: Colors.white.withValues(alpha: 0.9)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Card with step-by-step plain language instructions
  Widget _buildInstructionsCard() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.paddingMedium),
      decoration: BoxDecoration(
        color: AppTheme.backgroundCard,
        borderRadius: BorderRadius.circular(AppTheme.borderRadiusLarge),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: route.steps.map((step) => _buildStepTile(step)).toList(),
      ),
    );
  }

  /// A single step in the directions list
  Widget _buildStepTile(RouteStep step) {
    Color bgColor;
    Color borderColor;
    switch (step.type) {
      case StepType.start:
        bgColor = AppTheme.successGreen.withValues(alpha: 0.1);
        borderColor = AppTheme.successGreen;
        break;
      case StepType.arrive:
        bgColor = AppTheme.primaryBlue.withValues(alpha: 0.1);
        borderColor = AppTheme.primaryBlue;
        break;
      case StepType.change:
        bgColor = AppTheme.accentOrange.withValues(alpha: 0.15);
        borderColor = AppTheme.accentOrange;
        break;
      case StepType.travel:
        bgColor = Colors.grey.withValues(alpha: 0.05);
        borderColor = Colors.grey.withValues(alpha: 0.2);
        break;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 2),
      ),
      child: Row(
        children: [
          // Line color indicator
          Container(
            width: 8, height: 48,
            decoration: BoxDecoration(
              color: AppTheme.lineColor(step.line),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              step.instruction,
              style: TextStyle(
                fontSize: 24, // Huge font size for elderly
                fontWeight: (step.type == StepType.start || step.type == StepType.arrive || step.type == StepType.change)
                    ? FontWeight.bold
                    : FontWeight.w600,
                color: AppTheme.textDark,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Large back button
  Widget _buildBackButton(BuildContext context) {
    return SizedBox(
      height: 75,
      child: ElevatedButton.icon(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.search_rounded, size: 36),
        label: const Text('بحث عن رحلة أخرى', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.primaryBlue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppTheme.borderRadiusLarge)),
          elevation: 4,
        ),
      ),
    );
  }
}
