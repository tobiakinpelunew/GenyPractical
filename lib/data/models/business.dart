class Business {
  final String id;
  final String name;
  final String location;
  final String contactNumber;
  final DateTime lastUpdated;

  Business({
    required this.id,
    required this.name,
    required this.location,
    required this.contactNumber,
    required this.lastUpdated,
  });

  factory Business.fromJson(Map<String, dynamic> json) {
    return Business(
      id: _generateId(json['biz_name'] ?? ''),
      name: _validateName(json['biz_name']),
      location: _validateLocation(json['bss_location']),
      contactNumber: _validateContactNumber(json['contct_no']),
      lastUpdated: DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'contactNumber': contactNumber,
      'lastUpdated': lastUpdated.toIso8601String(),
    };
  }

  static String _generateId(String name) {
    return '${name.toLowerCase().replaceAll(' ', '_')}_${DateTime.now().millisecondsSinceEpoch}';
  }

  static String _validateName(String? name) {
    if (name == null || name.isEmpty) {
      throw FormatException('Business name is required');
    }
    return name.trim();
  }

  static String _validateLocation(String? location) {
    if (location == null || location.isEmpty) {
      throw FormatException('Location is required');
    }
    return location.trim();
  }

  static String _validateContactNumber(String? contactNumber) {
    if (contactNumber == null || contactNumber.isEmpty) {
      throw FormatException('Contact number is required');
    }

    final cleanedNumber = contactNumber.replaceAll(RegExp(r'[^\d+]'), '');

    if (cleanedNumber.isEmpty) {
      throw FormatException('Invalid contact number format');
    }

    return cleanedNumber;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Business && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
