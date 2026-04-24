import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/check_in_record.dart';

class StorageService {
  static const String _recordsKey = 'check_in_records';
  static const String _safeLatKey = 'safe_lat';
  static const String _safeLngKey = 'safe_lng';
  static const String _safeRadiusKey = 'safe_radius';
  static const String _landmarkNameKey = 'landmark_name';

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> saveRecords(List<CheckInRecord> records) async {
    final encoded = records.map((record) => record.toMap()).toList();
    await _prefs?.setString(_recordsKey, jsonEncode(encoded));
  }

  List<CheckInRecord> loadRecords() {
    final raw = _prefs?.getString(_recordsKey);
    if (raw == null || raw.isEmpty) {
      return <CheckInRecord>[];
    }

    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => CheckInRecord.fromMap(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveSafeZone({
    required double latitude,
    required double longitude,
    required double radiusInMeters,
  }) async {
    await _prefs?.setDouble(_safeLatKey, latitude);
    await _prefs?.setDouble(_safeLngKey, longitude);
    await _prefs?.setDouble(_safeRadiusKey, radiusInMeters);
  }

  ({double lat, double lng, double radius})? loadSafeZone() {
    final lat = _prefs?.getDouble(_safeLatKey);
    final lng = _prefs?.getDouble(_safeLngKey);
    final radius = _prefs?.getDouble(_safeRadiusKey);
    if (lat == null || lng == null || radius == null) {
      return null;
    }

    return (lat: lat, lng: lng, radius: radius);
  }

  Future<void> saveLandmarkName(String value) async {
    await _prefs?.setString(_landmarkNameKey, value);
  }

  String loadLandmarkName() {
    return _prefs?.getString(_landmarkNameKey) ?? 'Hedef Nokta';
  }
}
