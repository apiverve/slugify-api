/// Response models for the Slugify API.

/// API Response wrapper.
class SlugifyResponse {
  final String status;
  final dynamic error;
  final SlugifyData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  SlugifyResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory SlugifyResponse.fromJson(Map<String, dynamic> json) => SlugifyResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? SlugifyData.fromJson(json['data']) : null,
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

/// Response data for the Slugify API.

class SlugifyData {
  String? original;
  String? slug;
  String? separator;
  bool? lowercase;
  num? length;
  dynamic warning;

  SlugifyData({
    this.original,
    this.slug,
    this.separator,
    this.lowercase,
    this.length,
    this.warning,
  });

  factory SlugifyData.fromJson(Map<String, dynamic> json) => SlugifyData(
      original: json['original'],
      slug: json['slug'],
      separator: json['separator'],
      lowercase: json['lowercase'],
      length: json['length'],
      warning: json['warning'],
    );
}

class SlugifyRequest {
  String text;
  String? separator;
  bool? lowercase;

  SlugifyRequest({
    required this.text,
    this.separator,
    this.lowercase,
  });

  Map<String, dynamic> toJson() => {
      'text': text,
      if (separator != null) 'separator': separator,
      if (lowercase != null) 'lowercase': lowercase,
    };
}
