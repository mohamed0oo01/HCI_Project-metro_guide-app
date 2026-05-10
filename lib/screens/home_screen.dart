
library;

import 'package:flutter/material.dart';
import '../data/metro_data.dart';
import '../logic/route_finder.dart';
import '../theme/app_theme.dart';
import 'result_screen.dart';
import 'ticket_prices_screen.dart';
import 'emergency_numbers_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _fromStation;
  String? _toStation;
  final List<String> _stationNames = MetroData.stationDisplayNames;

  void _showRoute() {
    if (_fromStation == null || _toStation == null) {
      _showMessage('من فضلك اختار محطة الانطلاق والوصول.');
      return;
    }

    final result = RouteFinder.findRoute(_fromStation!, _toStation!);

    if (result.isError) {
      _showMessage(result.error!);
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ResultScreen(route: result),
      ),
    );
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center),
        backgroundColor: AppTheme.errorRed,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _swapStations() {
    setState(() {
      final temp = _fromStation;
      _fromStation = _toStation;
      _toStation = temp;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppTheme.backgroundLight,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppTheme.paddingLarge),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 16),
                _buildHeader(),
                const SizedBox(height: 32),
                _buildSelectionCard(),
                const SizedBox(height: 24),
                _buildRouteButton(),
                const SizedBox(height: 32),
                _buildFeaturesGrid(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                offset: const Offset(0, 8),
              )
            ],
          ),
          child: ClipOval(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Image.asset(
                'assets/app_icon.png',
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('دليلك للمترو',
            style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppTheme.textDark)),
        const SizedBox(height: 4),
        const Text('عايز تروح فين؟',
            style: TextStyle(fontSize: 20, color: AppTheme.textMedium)),
      ],
    );
  }

  Widget _buildSelectionCard() {
    return Container(
      padding: const EdgeInsets.all(AppTheme.paddingLarge),
      decoration: BoxDecoration(
        color: AppTheme.backgroundCard,
        borderRadius: BorderRadius.circular(AppTheme.borderRadiusLarge),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        children: [
          _buildStationDropdown(
            label: 'محطة الانطلاق',
            icon: Icons.trip_origin_rounded,
            iconColor: AppTheme.successGreen,
            value: _fromStation,
            onChanged: (v) => setState(() => _fromStation = v),
          ),
          const SizedBox(height: 8),
          IconButton(
            onPressed: _swapStations,
            icon: const Icon(Icons.swap_vert_rounded, size: 36),
            color: AppTheme.primaryBlue,
            tooltip: 'تبديل المحطات',
            style: IconButton.styleFrom(
              backgroundColor: AppTheme.primaryBlue.withValues(alpha: 0.1),
              minimumSize: const Size(56, 56),
            ),
          ),
          const SizedBox(height: 8),
          _buildStationDropdown(
            label: 'محطة الوصول',
            icon: Icons.location_on_rounded,
            iconColor: AppTheme.errorRed,
            value: _toStation,
            onChanged: (v) => setState(() => _toStation = v),
          ),
        ],
      ),
    );
  }

  Widget _buildStationDropdown({
    required String label,
    required IconData icon,
    required Color iconColor,
    required String? value,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryBlue)),
        const SizedBox(height: 8),
        Container(
          height: 70, // Larger input for elderly
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300, width: 2),
            borderRadius: BorderRadius.circular(AppTheme.borderRadius),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppTheme.borderRadius),
            onTap: () => _showStationPicker(value, onChanged),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Icon(icon, color: iconColor, size: 32),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      value ?? 'اضغط للاختيار...',
                      style: value != null
                          ? const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.textDark)
                          : const TextStyle(fontSize: 20, color: Colors.grey),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down_rounded,
                      size: 32, color: Colors.grey),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showStationPicker(String? current, ValueChanged<String?> onChanged) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: _StationPickerSheet(
          stations: _stationNames,
          selected: current,
          onSelected: (name) {
            onChanged(name);
            Navigator.pop(ctx);
          },
        ),
      ),
    );
  }

  Widget _buildRouteButton() {
    return Container(
      height: 75,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTheme.borderRadius),
        gradient: const LinearGradient(
          colors: [AppTheme.primaryBlue, AppTheme.primaryDark],
        ),
        boxShadow: AppTheme.buttonShadow,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppTheme.borderRadius),
          onTap: _showRoute,
          child: const Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.route_rounded, color: Colors.white, size: 36),
                SizedBox(width: 12),
                Text('اعرض المسار',
                    style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturesGrid(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _FeatureButton(
            icon: Icons.confirmation_num_rounded,
            color: AppTheme.successGreen,
            title: 'أسعار التذاكر',
            onTap: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const TicketPricesScreen())),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _FeatureButton(
            icon: Icons.phone_in_talk_rounded,
            color: AppTheme.errorRed,
            title: 'أرقام الطوارئ',
            onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const EmergencyNumbersScreen())),
          ),
        ),
      ],
    );
  }
}

class _FeatureButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final VoidCallback onTap;

  const _FeatureButton(
      {required this.icon,
      required this.color,
      required this.title,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 2),
          boxShadow: [
            BoxShadow(
                color: color.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 4))
          ],
        ),
        child: Column(
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 8),
            Text(title,
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textDark)),
          ],
        ),
      ),
    );
  }
}

class _StationPickerSheet extends StatefulWidget {
  final List<String> stations;
  final String? selected;
  final ValueChanged<String> onSelected;

  const _StationPickerSheet({
    required this.stations,
    required this.selected,
    required this.onSelected,
  });

  @override
  State<_StationPickerSheet> createState() => _StationPickerSheetState();
}

class _StationPickerSheetState extends State<_StationPickerSheet> {
  late List<String> _filtered;
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filtered = widget.stations;
  }

  void _filter(String query) {
    setState(() {
      _filtered = widget.stations
          .where((s) => s.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          Container(
            width: 50,
            height: 6,
            margin: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const Text('اختار المحطة',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: _searchController,
              onChanged: _filter,
              style: const TextStyle(fontSize: 22),
              decoration: InputDecoration(
                hintText: 'ابحث عن محطة...',
                prefixIcon: const Icon(Icons.search, size: 32),
                filled: true,
                fillColor: AppTheme.backgroundLight,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: _filtered.isEmpty
                ? const Center(
                    child: Text('لا توجد محطات بهذا الاسم',
                        style: TextStyle(fontSize: 22)))
                : ListView.builder(
                    itemCount: _filtered.length,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemBuilder: (_, i) {
                      final name = _filtered[i];
                      final isSelected = name == widget.selected;
                      final stations =
                          MetroData.findStationsByDisplayName(name);
                      final lines = stations.map((s) => s.line).toSet().toList()
                        ..sort();

                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          leading: CircleAvatar(
                            radius: 24,
                            backgroundColor: isSelected
                                ? AppTheme.primaryBlue
                                : AppTheme.lineColor(lines.first)
                                    .withValues(alpha: 0.15),
                            child: Icon(
                              Icons.directions_subway_rounded,
                              color: isSelected
                                  ? Colors.white
                                  : AppTheme.lineColor(lines.first),
                              size: 28,
                            ),
                          ),
                          title: Text(name,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.w600,
                              )),
                          subtitle: Text(
                            lines.map((l) => 'الخط $l').join(' و '),
                            style: const TextStyle(fontSize: 18),
                          ),
                          trailing: isSelected
                              ? const Icon(Icons.check_circle,
                                  color: AppTheme.primaryBlue, size: 36)
                              : null,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: BorderSide(
                                color: isSelected
                                    ? AppTheme.primaryBlue
                                    : Colors.grey.shade200,
                                width: 2),
                          ),
                          tileColor: isSelected
                              ? AppTheme.primaryBlue.withValues(alpha: 0.05)
                              : Colors.white,
                          onTap: () => widget.onSelected(name),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
