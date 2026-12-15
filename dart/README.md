# Slugify API - Dart/Flutter Client

Slugify converts text into clean, URL-friendly slugs with custom separators and optional lowercase formatting. Pass any raw string to get back the original text and its normalized slug with accents stripped, Cyrillic and Greek transliterated to Latin (Ukrainian by its official national scheme, so Київ becomes kyiv), and spaces replaced.

[![pub package](https://img.shields.io/pub/v/apiverve_slugify.svg)](https://pub.dev/packages/apiverve_slugify)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Slugify API](https://apiverve.com/marketplace/slugify?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_slugify: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_slugify/apiverve_slugify.dart';

void main() async {
  final client = SlugifyClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'text': 'Hello World! This is a Test & Example',
      'separator': '-',
      'lowercase': true
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "original": "Hello World! This is a Test & Example",
    "slug": "hello-world-this-is-a-test-example",
    "separator": "-",
    "lowercase": true,
    "length": 34,
    "warning": null
  }
}
```

## API Reference

- **API Home:** [Slugify API](https://apiverve.com/marketplace/slugify?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/slugify](https://docs.apiverve.com/ref/slugify?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
