class CheckInRecord {
  const CheckInRecord({
    required this.timestamp,
    required this.latitude,
    required this.longitude,
    required this.status,
    required this.note,
  });

  final DateTime timestamp;
  final double latitude;
  final double longitude;
  final String status;
  final String note;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'timestamp': timestamp.toIso8601String(),
      'latitude': latitude,
      'longitude': longitude,
      'status': status,
      'note': note,
    };
  }

  factory CheckInRecord.fromMap(Map<String, dynamic> map) {
    return CheckInRecord(
      timestamp: DateTime.parse(map['timestamp'] as String),
      latitude: (map['latitude'] as num).toDouble(),
      longitude: (map['longitude'] as num).toDouble(),
      status: map['status'] as String,
      note: map['note'] as String? ?? '',
    );
  }
}
