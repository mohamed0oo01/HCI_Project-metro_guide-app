/// ============================================================
/// metro_data.dart — Hardcoded Cairo Metro station data
/// ============================================================
/// Contains all stations for Lines 1, 2, and 3 of the Cairo
/// Metro system. Interchange stations have cross-references
/// to their counterparts on other lines.
/// ============================================================
library;

import '../models/station.dart';

class MetroData {
  /// Private constructor — this is a utility class
  MetroData._();

  // ══════════════════════════════════════════════════════════
  //  LINE 1: Helwan ↔ El-Marg (Blue Line)
  // ══════════════════════════════════════════════════════════
  static final List<Station> _line1 = [
    const Station(name: 'Helwan', line: 1, next: ['Ain Helwan']),
    const Station(name: 'Ain Helwan', line: 1, next: ['Helwan', 'Helwan University']),
    const Station(name: 'Helwan University', line: 1, next: ['Ain Helwan', 'Wadi Hof']),
    const Station(name: 'Wadi Hof', line: 1, next: ['Helwan University', 'Hadayek Helwan']),
    const Station(name: 'Hadayek Helwan', line: 1, next: ['Wadi Hof', 'El-Maasara']),
    const Station(name: 'El-Maasara', line: 1, next: ['Hadayek Helwan', 'Tora El-Asmant']),
    const Station(name: 'Tora El-Asmant', line: 1, next: ['El-Maasara', 'Kozzika']),
    const Station(name: 'Kozzika', line: 1, next: ['Tora El-Asmant', 'Tora El-Balad']),
    const Station(name: 'Tora El-Balad', line: 1, next: ['Kozzika', 'Sakanat El-Maadi']),
    const Station(name: 'Sakanat El-Maadi', line: 1, next: ['Tora El-Balad', 'Maadi']),
    const Station(name: 'Maadi', line: 1, next: ['Sakanat El-Maadi', 'Hadayek El-Maadi']),
    const Station(name: 'Hadayek El-Maadi', line: 1, next: ['Maadi', 'Dar El-Salam']),
    const Station(name: 'Dar El-Salam', line: 1, next: ['Hadayek El-Maadi', 'El-Zahraa']),
    const Station(name: 'El-Zahraa', line: 1, next: ['Dar El-Salam', 'Mar Girgis']),
    const Station(name: 'Mar Girgis', line: 1, next: ['El-Zahraa', 'El-Malek El-Saleh']),
    const Station(name: 'El-Malek El-Saleh', line: 1, next: ['Mar Girgis', 'Al-Sayeda Zeinab']),
    const Station(
      name: 'Al-Sayeda Zeinab',
      line: 1,
      next: ['El-Malek El-Saleh', 'Sadat'],
    ),
    // ★ INTERCHANGE: Sadat connects Line 1 ↔ Line 2
    const Station(
      name: 'Sadat',
      line: 1,
      next: ['Al-Sayeda Zeinab', 'Naguib'],
      interchangeWith: ['Sadat L2'],
    ),
    const Station(
      name: 'Naguib',
      line: 1,
      next: ['Sadat', 'Orabi'],
      interchangeWith: ['Naguib L3'],
    ),
    const Station(name: 'Orabi', line: 1, next: ['Naguib', 'Al-Shohadaa']),
    // ★ INTERCHANGE: Al-Shohadaa connects Line 1 ↔ Line 2
    const Station(
      name: 'Al-Shohadaa',
      line: 1,
      next: ['Orabi', 'Ghamra'],
      interchangeWith: ['Al-Shohadaa L2'],
    ),
    const Station(name: 'Ghamra', line: 1, next: ['Al-Shohadaa', 'El-Demerdash']),
    const Station(name: 'El-Demerdash', line: 1, next: ['Ghamra', 'Manshiet El-Sadr']),
    const Station(name: 'Manshiet El-Sadr', line: 1, next: ['El-Demerdash', 'Kobri El-Qobba']),
    const Station(name: 'Kobri El-Qobba', line: 1, next: ['Manshiet El-Sadr', 'Hammamat El-Qobba']),
    const Station(name: 'Hammamat El-Qobba', line: 1, next: ['Kobri El-Qobba', 'Saray El-Qobba']),
    const Station(name: 'Saray El-Qobba', line: 1, next: ['Hammamat El-Qobba', 'Hadayek El-Zaitoun']),
    const Station(name: 'Hadayek El-Zaitoun', line: 1, next: ['Saray El-Qobba', 'Helmeyet El-Zaitoun']),
    const Station(name: 'Helmeyet El-Zaitoun', line: 1, next: ['Hadayek El-Zaitoun', 'El-Matareyya']),
    const Station(name: 'El-Matareyya', line: 1, next: ['Helmeyet El-Zaitoun', 'Ain Shams']),
    const Station(name: 'Ain Shams', line: 1, next: ['El-Matareyya', 'Ezbet El-Nakhl']),
    const Station(name: 'Ezbet El-Nakhl', line: 1, next: ['Ain Shams', 'El-Marg']),
    const Station(name: 'El-Marg', line: 1, next: ['Ezbet El-Nakhl', 'New El-Marg']),
    const Station(name: 'New El-Marg', line: 1, next: ['El-Marg']),
  ];

  // ══════════════════════════════════════════════════════════
  //  LINE 2: Shobra El-Kheima ↔ El-Mounib (Red Line)
  // ══════════════════════════════════════════════════════════
  static final List<Station> _line2 = [
    const Station(name: 'Shobra El-Kheima', line: 2, next: ['Kolleyyet El-Zeraa']),
    const Station(name: 'Kolleyyet El-Zeraa', line: 2, next: ['Shobra El-Kheima', 'Mezallat']),
    const Station(name: 'Mezallat', line: 2, next: ['Kolleyyet El-Zeraa', 'Khalafawy']),
    const Station(name: 'Khalafawy', line: 2, next: ['Mezallat', 'St. Teresa']),
    const Station(name: 'St. Teresa', line: 2, next: ['Khalafawy', 'Rod El-Farag']),
    const Station(name: 'Rod El-Farag', line: 2, next: ['St. Teresa', 'Massara']),
    const Station(name: 'Massara', line: 2, next: ['Rod El-Farag', 'Al-Shohadaa L2']),
    // ★ INTERCHANGE: Al-Shohadaa connects Line 2 ↔ Line 1
    const Station(
      name: 'Al-Shohadaa L2',
      line: 2,
      next: ['Massara', 'Attaba L2'],
      interchangeWith: ['Al-Shohadaa'],
    ),
    // ★ INTERCHANGE: Attaba connects Line 2 ↔ Line 3
    const Station(
      name: 'Attaba L2',
      line: 2,
      next: ['Al-Shohadaa L2', 'Mohamed Naguib L2'],
      interchangeWith: ['Attaba L3'],
    ),
    const Station(
      name: 'Mohamed Naguib L2',
      line: 2,
      next: ['Attaba L2', 'Sadat L2'],
    ),
    // ★ INTERCHANGE: Sadat connects Line 2 ↔ Line 1
    const Station(
      name: 'Sadat L2',
      line: 2,
      next: ['Mohamed Naguib L2', 'Opera'],
      interchangeWith: ['Sadat'],
    ),
    const Station(name: 'Opera', line: 2, next: ['Sadat L2', 'Dokki']),
    const Station(name: 'Dokki', line: 2, next: ['Opera', 'Bohooth']),
    const Station(name: 'Bohooth', line: 2, next: ['Dokki', 'Cairo University']),
    const Station(name: 'Cairo University', line: 2, next: ['Bohooth', 'Faisal']),
    const Station(name: 'Faisal', line: 2, next: ['Cairo University', 'Giza']),
    const Station(name: 'Giza', line: 2, next: ['Faisal', 'Omm El-Masryeen']),
    const Station(name: 'Omm El-Masryeen', line: 2, next: ['Giza', 'Sakiat Mekki']),
    const Station(name: 'Sakiat Mekki', line: 2, next: ['Omm El-Masryeen', 'El-Mounib']),
    const Station(name: 'El-Mounib', line: 2, next: ['Sakiat Mekki']),
  ];

  // ══════════════════════════════════════════════════════════
  //  LINE 3: Adly Mansour ↔ Kit Kat (Green Line)
  // ══════════════════════════════════════════════════════════
  static final List<Station> _line3 = [
    const Station(name: 'Adly Mansour', line: 3, next: ['El-Haykestep']),
    const Station(name: 'El-Haykestep', line: 3, next: ['Adly Mansour', 'Omar Ibn El-Khattab']),
    const Station(name: 'Omar Ibn El-Khattab', line: 3, next: ['El-Haykestep', 'Qobaa']),
    const Station(name: 'Qobaa', line: 3, next: ['Omar Ibn El-Khattab', 'Hesham Barakat']),
    const Station(name: 'Hesham Barakat', line: 3, next: ['Qobaa', 'El-Nozha']),
    const Station(name: 'El-Nozha', line: 3, next: ['Hesham Barakat', 'Nadi El-Shams']),
    const Station(name: 'Nadi El-Shams', line: 3, next: ['El-Nozha', 'Alf Maskan']),
    const Station(name: 'Alf Maskan', line: 3, next: ['Nadi El-Shams', 'Heliopolis']),
    const Station(name: 'Heliopolis', line: 3, next: ['Alf Maskan', 'Haroun']),
    const Station(name: 'Haroun', line: 3, next: ['Heliopolis', 'Al-Ahram']),
    const Station(name: 'Al-Ahram', line: 3, next: ['Haroun', 'Koleyet El-Banat']),
    const Station(name: 'Koleyet El-Banat', line: 3, next: ['Al-Ahram', 'Stadium']),
    const Station(name: 'Stadium', line: 3, next: ['Koleyet El-Banat', 'Fair Zone']),
    const Station(name: 'Fair Zone', line: 3, next: ['Stadium', 'Abbassia']),
    const Station(name: 'Abbassia', line: 3, next: ['Fair Zone', 'Abdou Pasha']),
    const Station(name: 'Abdou Pasha', line: 3, next: ['Abbassia', 'Bab El-Shaaria']),
    const Station(name: 'Bab El-Shaaria', line: 3, next: ['Abdou Pasha', 'Attaba L3']),
    // ★ INTERCHANGE: Attaba connects Line 3 ↔ Line 2
    const Station(
      name: 'Attaba L3',
      line: 3,
      next: ['Bab El-Shaaria', 'Nasser L3'],
      interchangeWith: ['Attaba L2'],
    ),
    const Station(
      name: 'Nasser L3',
      line: 3,
      next: ['Attaba L3', 'Maspero'],
    ),
    // ★ INTERCHANGE: Naguib connects Line 3 ↔ Line 1
    const Station(
      name: 'Naguib L3',
      line: 3,
      next: ['Nasser L3', 'Maspero'],
      interchangeWith: ['Naguib'],
    ),
    const Station(name: 'Maspero', line: 3, next: ['Nasser L3', 'Safaa Hegazy']),
    const Station(name: 'Safaa Hegazy', line: 3, next: ['Maspero', 'Kit Kat']),
    const Station(name: 'Kit Kat', line: 3, next: ['Safaa Hegazy']),
  ];

  // ══════════════════════════════════════════════════════════
  //  PUBLIC ACCESSORS
  // ══════════════════════════════════════════════════════════

  /// All stations across all lines
  static List<Station> get allStations => [..._line1, ..._line2, ..._line3];

  /// Stations for a specific line
  static List<Station> stationsForLine(int line) {
    switch (line) {
      case 1:
        return _line1;
      case 2:
        return _line2;
      case 3:
        return _line3;
      default:
        return [];
    }
  }

  /// Get unique user-facing station names (without the L2/L3 suffixes)
  /// This is what users see in the dropdown
  static List<String> get stationDisplayNames {
    final Set<String> names = {};
    for (final s in allStations) {
      names.add(_displayName(s.name));
    }
    final list = names.toList()..sort();
    return list;
  }

  /// Convert internal name to display name
  /// e.g. "Sadat L2" → "Sadat", "Al-Shohadaa L2" → "Al-Shohadaa"
  static String _displayName(String internalName) {
    return internalName
        .replaceAll(' L2', '')
        .replaceAll(' L3', '');
  }

  /// Get display name for a station
  static String displayName(String internalName) => _displayName(internalName);

  /// Find all internal station entries matching a display name
  /// e.g. "Sadat" → ["Sadat" (L1), "Sadat L2" (L2)]
  static List<Station> findStationsByDisplayName(String displayName) {
    return allStations.where((s) => _displayName(s.name) == displayName).toList();
  }

  /// Find a station by its exact internal name
  static Station? findStation(String name) {
    try {
      return allStations.firstWhere((s) => s.name == name);
    } catch (_) {
      return null;
    }
  }
}
