/// ============================================================
/// route_finder.dart — Route calculation logic
/// ============================================================
/// Finds the best route between two stations using BFS.
/// Supports same-line travel and one-interchange routes.
/// Returns step-by-step instructions in plain language.
/// ============================================================
library;

import '../data/metro_data.dart';

/// Represents a single step in the route instructions
class RouteStep {
  final String instruction;   // Plain-language instruction
  final String stationName;   // Station involved
  final int line;             // Metro line number
  final StepType type;        // Type of step (board, travel, change, arrive)

  const RouteStep({
    required this.instruction,
    required this.stationName,
    required this.line,
    required this.type,
  });
}

/// Types of steps in a route
enum StepType { start, travel, change, arrive }

/// The complete route result
class RouteResult {
  final List<RouteStep> steps;         // Step-by-step instructions
  final List<String> stationPath;      // Ordered list of station names
  final int totalStations;            // Total stations to travel
  final bool hasInterchange;          // Whether route includes a line change
  final String? error;                // Error message, if any

  const RouteResult({
    this.steps = const [],
    this.stationPath = const [],
    this.totalStations = 0,
    this.hasInterchange = false,
    this.error,
  });

  /// Whether this result represents an error
  bool get isError => error != null;

  /// Factory for error results
  factory RouteResult.error(String message) => RouteResult(error: message);
}

/// Main route finding class
class RouteFinder {
  /// Find a route between two stations (by display name)
  static RouteResult findRoute(String fromDisplay, String toDisplay) {
    // ── Validation ──────────────────────────────────────────
    if (fromDisplay.isEmpty || toDisplay.isEmpty) {
      return RouteResult.error('من فضلك اختار المحطتين.');
    }
    if (fromDisplay == toDisplay) {
      return RouteResult.error('أنت اخترت نفس المحطة مرتين!\nمن فضلك اختار محطتين مختلفتين.');
    }

    // ── Find all station entries for the given display names ─
    final fromStations = MetroData.findStationsByDisplayName(fromDisplay);
    final toStations = MetroData.findStationsByDisplayName(toDisplay);

    if (fromStations.isEmpty) {
      return RouteResult.error('محطة "$fromDisplay" غير موجودة.');
    }
    if (toStations.isEmpty) {
      return RouteResult.error('محطة "$toDisplay" غير موجودة.');
    }

    // ── Try to find the best route using BFS ────────────────
    List<String>? bestPath;

    // Try all combinations of from/to internal names
    for (final from in fromStations) {
      for (final to in toStations) {
        final path = _bfs(from.name, to.name);
        if (path != null) {
          if (bestPath == null || path.length < bestPath.length) {
            bestPath = path;
          }
        }
      }
    }

    if (bestPath == null) {
      return RouteResult.error(
        'عفواً، لا يوجد طريق مسجل بين\n"$fromDisplay" و "$toDisplay".',
      );
    }

    // ── Build step-by-step instructions ─────────────────────
    return _buildRouteResult(bestPath);
  }

  /// BFS to find shortest path between two stations
  static List<String>? _bfs(String startName, String endName) {
    // Build adjacency map from all stations
    final Map<String, List<String>> graph = {};
    for (final station in MetroData.allStations) {
      graph[station.name] = [...station.next, ...station.interchangeWith];
    }

    if (!graph.containsKey(startName) || !graph.containsKey(endName)) {
      return null;
    }

    // Standard BFS
    final visited = <String>{startName};
    final queue = <List<String>>[
      [startName]
    ];

    while (queue.isNotEmpty) {
      final path = queue.removeAt(0);
      final current = path.last;

      if (current == endName) return path;

      for (final neighbor in (graph[current] ?? [])) {
        if (!visited.contains(neighbor)) {
          visited.add(neighbor);
          queue.add([...path, neighbor]);
        }
      }
    }

    return null;
  }

  /// Build a RouteResult with human-readable steps from a path
  static RouteResult _buildRouteResult(List<String> path) {
    final steps = <RouteStep>[];
    final displayPath = <String>[];
    bool hasInterchange = false;

    // Group the path into segments by line
    final segments = <_Segment>[];
    _Segment? currentSegment;

    for (final name in path) {
      final station = MetroData.findStation(name);
      if (station == null) continue;

      final display = MetroData.displayName(name);
      displayPath.add(display);

      if (currentSegment == null || currentSegment.line != station.line) {
        // Start a new segment (different line)
        currentSegment = _Segment(line: station.line, stations: [name]);
        segments.add(currentSegment);
      } else {
        currentSegment.stations.add(name);
      }
    }

    // Build instructions from segments
    for (int i = 0; i < segments.length; i++) {
      final seg = segments[i];
      final isFirst = i == 0;
      final isLast = i == segments.length - 1;
      
      String lineName;
      if (seg.line == 1) {
        lineName = 'الخط الأول (الأزرق)';
      } else if (seg.line == 2) lineName = 'الخط الثاني (الأحمر)';
      else if (seg.line == 3) lineName = 'الخط الثالث (الأخضر)';
      else lineName = 'الخط ${seg.line}';

      final lineDirection = _getDirection(seg);

      if (isFirst) {
        // Starting instruction
        final startDisplay = MetroData.displayName(seg.stations.first);
        steps.add(RouteStep(
          instruction: '🚉 اركب من محطة $startDisplay',
          stationName: startDisplay,
          line: seg.line,
          type: StepType.start,
        ));

        if (seg.stations.length > 1) {
          steps.add(RouteStep(
            instruction: '🚇 اركب $lineName ($lineDirection)',
            stationName: startDisplay,
            line: seg.line,
            type: StepType.travel,
          ));

          final count = seg.stations.length - 1;
          steps.add(RouteStep(
            instruction: '📍 هتمر على $count محطات',
            stationName: '',
            line: seg.line,
            type: StepType.travel,
          ));
        }
      }

      if (!isFirst) {
        // This is after an interchange
        hasInterchange = true;
        final changeDisplay = MetroData.displayName(seg.stations.first);
        steps.add(RouteStep(
          instruction: '🔄 انزل في محطة $changeDisplay وبدل لـ $lineName',
          stationName: changeDisplay,
          line: seg.line,
          type: StepType.change,
        ));

        if (seg.stations.length > 1) {
          steps.add(RouteStep(
            instruction: '🚇 اركب $lineName ($lineDirection)',
            stationName: changeDisplay,
            line: seg.line,
            type: StepType.travel,
          ));

          final count = seg.stations.length - 1;
          steps.add(RouteStep(
            instruction: '📍 هتمر على $count محطات',
            stationName: '',
            line: seg.line,
            type: StepType.travel,
          ));
        }
      }

      if (isLast) {
        final endDisplay = MetroData.displayName(seg.stations.last);
        steps.add(RouteStep(
          instruction: '🏁 وصلت بالسلامة محطة $endDisplay',
          stationName: endDisplay,
          line: seg.line,
          type: StepType.arrive,
        ));
      }
    }

    return RouteResult(
      steps: steps,
      stationPath: displayPath,
      totalStations: path.length - 1,
      hasInterchange: hasInterchange,
    );
  }

  /// Determine the direction text for a segment
  static String _getDirection(_Segment seg) {
    if (seg.stations.length < 2) return '';

    final line = seg.line;
    final stations = MetroData.stationsForLine(line);
    final firstIdx = stations.indexWhere((s) => s.name == seg.stations.first);
    final lastIdx = stations.indexWhere((s) => s.name == seg.stations.last);

    if (firstIdx < 0 || lastIdx < 0) return '';

    // Determine direction based on position in line
    if (lastIdx > firstIdx) {
      // Traveling toward the end of the line
      return 'اتجاه: ${MetroData.displayName(stations.last.name)}';
    } else {
      // Traveling toward the start of the line
      return 'اتجاه: ${MetroData.displayName(stations.first.name)}';
    }
  }
}

/// Helper class for grouping stations by line during route building
class _Segment {
  final int line;
  final List<String> stations;

  _Segment({required this.line, required this.stations});
}
