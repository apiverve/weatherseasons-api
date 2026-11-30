/// Response models for the Weather Seasons API.

/// API Response wrapper.
class WeatherseasonsResponse {
  final String status;
  final dynamic error;
  final WeatherseasonsData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  WeatherseasonsResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory WeatherseasonsResponse.fromJson(Map<String, dynamic> json) => WeatherseasonsResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? WeatherseasonsData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Weather Seasons API.

class WeatherseasonsData {
  num? year;
  String? timezone;
  String? marchEquinox;
  String? juneSolstice;
  String? septemberEquinox;
  String? decemberSolstice;

  WeatherseasonsData({
    this.year,
    this.timezone,
    this.marchEquinox,
    this.juneSolstice,
    this.septemberEquinox,
    this.decemberSolstice,
  });

  factory WeatherseasonsData.fromJson(Map<String, dynamic> json) => WeatherseasonsData(
      year: json['year'],
      timezone: json['timezone'],
      marchEquinox: json['march_equinox'],
      juneSolstice: json['june_solstice'],
      septemberEquinox: json['september_equinox'],
      decemberSolstice: json['december_solstice'],
    );
}

class WeatherseasonsRequest {
  int? year;

  WeatherseasonsRequest({
    this.year,
  });

  Map<String, dynamic> toJson() => {
      if (year != null) 'year': year,
    };
}
