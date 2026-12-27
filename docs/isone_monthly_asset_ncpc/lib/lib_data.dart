import 'package:collection/collection.dart';
import 'package:isone_monthly_asset_ncpc/settings.dart';

typedef Trace = Map<String, dynamic>;
typedef Layout = Map<String, dynamic>;

void makeTraces(List<Map<String, Object?>> rows) {
  traces.clear();
  final grouped = groupBy(rows, (row) {
    final parts = <String>[];
    if (splitByZone) {
      parts.add(row['zone_ptid']?.toString() ?? 'All zones');
    }
    if (splitByAssetType) {
      parts.add(row['asset_type']?.toString() ?? 'All asset types');
    }
    if (splitByAssetName) {
      parts.add(row['asset_name']?.toString() ?? 'All assets');
    }
    return parts.isEmpty ? 'Total' : parts.join(' / ');
  });

  for (final entry in grouped.entries) {
    final values = [...entry.value]
      ..sort((a, b) => (a['month'] as int).compareTo(b['month'] as int));
    traces.add({
      'x': values.map((row) {
        final month = row['month'].toString();
        return '${month.substring(0, 4)}-${month.substring(4)}';
      }).toList(),
      'y': values.map((row) => row['ncpc_credit']).toList(),
      'name': entry.key,
      'mode': 'lines+markers',
    });
  }
}

void makeLayout() {
  layout = {
    'title': {'text': 'ISONE historical NCPC payments'},
    'xaxis': {
      'title': {'text': 'Month'},
    },
    'yaxis': {
      'title': {'text': 'NCPC credits, \$'},
      'tickformat': '\$,.0f',
    },
    'hovermode': 'closest',
    'height': 500,
    'margin': {'l': 70, 'r': 20, 't': 60, 'b': 60},
  };
}
