/// Slugify API client for Dart/Flutter
///
/// Slugify converts text into clean, URL-friendly slugs with custom separators and optional lowercase formatting. Pass any raw string to get back the original text and its normalized slug with accents stripped, Cyrillic and Greek transliterated to Latin (Ukrainian by its official national scheme, so Київ becomes kyiv), and spaces replaced.
///
/// For more information, visit: https://apiverve.com/marketplace/slugify?utm_source=dart&utm_medium=referral&utm_content=readme
library apiverve_slugify;

export 'src/client.dart';
export 'src/models.dart';
