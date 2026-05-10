
library;

import 'package:flutter/material.dart';
import '../data/metro_data.dart';
import '../theme/app_theme.dart';

class RouteMap extends StatelessWidget {
  final List<String> stationPath;

  const RouteMap({super.key, required this.stationPath});

  @override
  Widget build(BuildContext context) {
    if (stationPath.isEmpty) return const SizedBox.shrink();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 15, offset: const Offset(0, 8)),
          ],
        ),
        child: Column(
          children: List.generate(stationPath.length, (i) {
            final name = stationPath[i];
            final isFirst = i == 0;
            final isLast = i == stationPath.length - 1;

            final stationEntries = MetroData.findStationsByDisplayName(name);
            final lineNum = stationEntries.isNotEmpty ? stationEntries.first.line : 1;
            final color = AppTheme.lineColor(lineNum);

            final isInterchange = stationEntries.any((s) => s.isInterchange);
            bool lineChanges = false;
            int nextLineNum = lineNum;
            if (i < stationPath.length - 1) {
              final nextEntries = MetroData.findStationsByDisplayName(stationPath[i + 1]);
              if (nextEntries.isNotEmpty) {
                nextLineNum = nextEntries.first.line;
                if (nextLineNum != lineNum) lineChanges = true;
              }
            }

            final isActualInterchange = isInterchange && lineChanges;

            return _buildFlowchartNode(
              name: name,
              color: color,
              isFirst: isFirst,
              isLast: isLast,
              isInterchange: isActualInterchange,
              lineNum: lineNum,
              nextLineNum: isLast ? null : nextLineNum,
            );
          }),
        ),
      ),
    );
  }

  Widget _buildFlowchartNode({
    required String name,
    required Color color,
    required bool isFirst,
    required bool isLast,
    required bool isInterchange,
    required int lineNum,
    int? nextLineNum,
  }) {
    Color nextColor = nextLineNum != null ? AppTheme.lineColor(nextLineNum) : color;
    
    // Draw the node
    Widget node;
    
    if (isFirst) {
      node = _buildStartNode(name, color, lineNum);
    } else if (isLast) {
      node = _buildEndNode(name, color);
    } else if (isInterchange) {
      node = _buildInterchangeNode(name, color, nextColor, lineNum, nextLineNum!);
    } else {
      node = _buildNormalNode(name, color);
    }

    return Column(
      children: [
        node,
        // The connecting line
        if (!isLast)
           Container(
             width: 32,
             height: 56,
             decoration: BoxDecoration(
               gradient: LinearGradient(
                 begin: Alignment.topCenter,
                 end: Alignment.bottomCenter,
                 colors: [color, nextColor],
               ),
               borderRadius: BorderRadius.circular(16),
             ),
             child: const Center(
               child: Icon(Icons.keyboard_double_arrow_down_rounded, color: Colors.white, size: 28),
             ),
           ),
      ],
    );
  }

  Widget _buildStartNode(String name, Color color, int lineNum) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: color.withValues(alpha: 0.4), blurRadius: 12, offset: const Offset(0, 6))],
      ),
      child: Column(
        children: [
          const Text('محطة البداية 🏁', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(name, style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w900), textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(16)),
            child: Text('الخط $lineNum', style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          )
        ],
      ),
    );
  }

  Widget _buildEndNode(String name, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white, width: 4),
        boxShadow: [BoxShadow(color: color.withValues(alpha: 0.4), blurRadius: 12, offset: const Offset(0, 6))],
      ),
      child: Column(
        children: [
          const Text('نقطة الوصول 🎉', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(name, style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w900), textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildNormalNode(String name, Color color) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 4),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.directions_subway_filled_rounded, color: color, size: 36),
          const SizedBox(width: 16),
          Flexible(child: Text(name, style: TextStyle(color: AppTheme.textDark, fontSize: 28, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
        ],
      ),
    );
  }

  Widget _buildInterchangeNode(String name, Color color1, Color color2, int line1, int line2) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
      decoration: BoxDecoration(
        color: AppTheme.accentOrange, // Noticeable warning color
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppTheme.accentOrange.withValues(alpha: 0.4), blurRadius: 12, offset: const Offset(0, 6))],
        border: Border.all(color: Colors.white, width: 4),
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.warning_rounded, color: Colors.white, size: 40),
              SizedBox(width: 12),
              Text('انزل وبدل هنا ⚠️', style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900)),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
            child: Text(name, style: const TextStyle(color: AppTheme.accentOrange, fontSize: 36, fontWeight: FontWeight.w900), textAlign: TextAlign.center),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _lineBadge(line1, color1),
              const Padding(
                 padding: EdgeInsets.symmetric(horizontal: 12),
                 child: Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 36),
              ),
              _lineBadge(line2, color2),
            ],
          )
        ],
      ),
    );
  }

  Widget _lineBadge(int line, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.white, width: 2)),
      child: Text('الخط $line', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
    );
  }
}
