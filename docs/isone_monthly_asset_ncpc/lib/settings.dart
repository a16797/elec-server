import 'package:isone_monthly_asset_ncpc/lib_data.dart';

int startMonth = 202301;
int endMonth = 203012;

String? zonePtid;
String? assetType;
String? assetName;
/// Either DA or RT
String? market;

/// The Plotly chart settings for splitting the data
bool splitByZone = false;
bool splitByAssetType = false;
bool splitByAssetName = false;

/// What the query to the db returns
List<Map<String, Object?>> rows = [];
List<Trace> traces = [];
Layout layout = {};


const columns = <String>['month', 'zone_ptid', 'asset_name', 'ncpc_credit'];

const pageSize = 15;
