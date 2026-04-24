import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/check_in_record.dart';
import '../services/location_service.dart';
import '../services/storage_service.dart';

class SafetyProvider extends ChangeNotifier {
  SafetyProvider(this._storageService);

  final StorageService _storageService;
  final LocationService _locationService = LocationService();

  List<CheckInRecord> _records = <CheckInRecord>[];
  bool _isBusy = false;
  String? _message;
  String landmarkName = 'Hedef Nokta';
  double? safeLatitude;
  double? safeLongitude;
  double safeRadiusInMeters = 80;
  double? lastDistanceMeters;

  List<CheckInRecord> get records => List<CheckInRecord>.unmodifiable(_records);
  bool get isBusy => _isBusy;
  String? get message => _message;

  Future<void> loadInitialData() async {
    _records = _storageService.loadRecords();
    landmarkName = _storageService.loadLandmarkName();
    final safeZone = _storageService.loadSafeZone();
    if (safeZone != null) {
      safeLatitude = safeZone.lat;
      safeLongitude = safeZone.lng;
      safeRadiusInMeters = safeZone.radius;
    }
    notifyListeners();
  }

  Future<void> saveLandmarkName(String value) async {
    landmarkName = value.trim().isEmpty ? 'Hedef Nokta' : value.trim();
    await _storageService.saveLandmarkName(landmarkName);
    _setMessage('Hedef nokta adi kaydedildi.');
    notifyListeners();
  }

  Future<void> setCurrentLocationAsSafeZone() async {
    await _runGuarded(() async {
      final position = await _locationService.getCurrentPosition();
      safeLatitude = position.latitude;
      safeLongitude = position.longitude;
      await _storageService.saveSafeZone(
        latitude: position.latitude,
        longitude: position.longitude,
        radiusInMeters: safeRadiusInMeters,
      );
      _setMessage('$landmarkName konumu kaydedildi.');
    });
  }

  Future<void> updateSafeRadius(double radius) async {
    safeRadiusInMeters = radius;
    if (safeLatitude != null && safeLongitude != null) {
      await _storageService.saveSafeZone(
        latitude: safeLatitude!,
        longitude: safeLongitude!,
        radiusInMeters: radius,
      );
    }
    notifyListeners();
  }

  Future<void> performCheckIn({String note = ''}) async {
    await _runGuarded(() async {
      final position = await _locationService.getCurrentPosition();
      var status = 'uzak';
      var distance = 0.0;

      if (safeLatitude != null && safeLongitude != null) {
        distance = _locationService.calculateDistanceMeters(
          startLatitude: safeLatitude!,
          startLongitude: safeLongitude!,
          endLatitude: position.latitude,
          endLongitude: position.longitude,
        );
        if (distance <= 15) {
          status = 'ulasildi';
        } else if (distance <= safeRadiusInMeters) {
          status = 'yaklasti';
        }
      }

      lastDistanceMeters = distance;
      _records = <CheckInRecord>[
        CheckInRecord(
          timestamp: DateTime.now(),
          latitude: position.latitude,
          longitude: position.longitude,
          status: status,
          note: note,
        ),
        ..._records,
      ];
      await _storageService.saveRecords(_records);

      if (status == 'ulasildi') {
        await HapticFeedback.heavyImpact();
        await Future<void>.delayed(const Duration(milliseconds: 250));
        await HapticFeedback.heavyImpact();
        _setMessage('$landmarkName noktasina ulastiniz.');
      } else if (status == 'yaklasti') {
        await HapticFeedback.mediumImpact();
        _setMessage(
          '$landmarkName yakinda. Yaklasik ${distance.round()} metre kaldi.',
        );
      } else {
        await HapticFeedback.selectionClick();
        _setMessage(
          '$landmarkName henuz uzakta. Yaklasik ${distance.round()} metre kaldi.',
        );
      }
    });
  }

  Future<void> triggerCalmingMode() async {
    _isBusy = true;
    notifyListeners();
    const steps = <Future<void> Function()>[
      HapticFeedback.heavyImpact,
      HapticFeedback.selectionClick,
      HapticFeedback.selectionClick,
      HapticFeedback.heavyImpact,
    ];
    for (final step in steps) {
      await step();
      await Future<void>.delayed(const Duration(milliseconds: 450));
    }
    _isBusy = false;
    _setMessage('Titresimli yon bulma sinyali tamamlandi.');
    notifyListeners();
  }

  void _setMessage(String value) {
    _message = value;
  }

  Future<void> _runGuarded(Future<void> Function() action) async {
    _isBusy = true;
    _message = null;
    notifyListeners();
    try {
      await action();
    } on LocationException catch (error) {
      _setMessage(error.message);
    } catch (_) {
      _setMessage('Beklenmeyen bir hata olustu. Lutfen tekrar deneyin.');
    } finally {
      _isBusy = false;
      notifyListeners();
    }
  }
}
