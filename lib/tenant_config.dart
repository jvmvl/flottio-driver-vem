class TenantResolution {
  final String slug;
  final String url;
  final bool isCustomUrl;

  const TenantResolution({
    required this.slug,
    required this.url,
    this.isCustomUrl = false,
  });
}

class TenantConfig {
  static const String urlKey = 'url';
  static const String tenantSlugKey = 'tenant_slug';
  static const String fixedSlug = 'vem';
  static const String defaultSlug = fixedSlug;

  static TenantResolution get defaultTenant => TenantResolution(
        slug: defaultSlug,
        url: buildFlottioUrl(defaultSlug),
      );

  static final RegExp _slugPattern = RegExp(r'^[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?$');

  /// Builds the canonical Flottio Driver URL for a given client slug, e.g.:
  /// "cegelec" -> "https://driver.cegelec.flottio.com"
  static String buildFlottioUrl(String slug) {
    final normalized = slug.trim().toLowerCase();
    return 'https://driver.$normalized.flottio.com';
  }

  /// Resolves raw user input into a [TenantResolution] (or null if invalid).
  ///
  /// Supports:
  /// 1. Client slug directly: "cegelec" -> https://driver.cegelec.flottio.com
  /// 2. Partial or full Flottio domain:
  ///    - "cegelec.flottio.com" -> https://driver.cegelec.flottio.com
  ///    - "driver.cegelec.flottio.com" -> https://driver.cegelec.flottio.com
  ///    - "https://driver.cegelec.flottio.com/" -> https://driver.cegelec.flottio.com
  /// 3. Direct custom URL for local development / private server testing:
  ///    - "http://10.0.2.2:8084" or "http://192.168.1.50:8084"
  static TenantResolution? resolve(String rawInput) {
    var input = rawInput.trim();
    if (input.isEmpty) return null;

    final lower = input.toLowerCase();

    // Check if the user entered a Flottio domain (with or without scheme)
    var candidate = lower.replaceFirst(RegExp(r'^https?://'), '');
    candidate = candidate.split('/').first.split('?').first;

    if (candidate.endsWith('.flottio.com')) {
      var subdomain = candidate.substring(0, candidate.length - '.flottio.com'.length);
      if (subdomain.startsWith('driver.')) {
        subdomain = subdomain.substring('driver.'.length);
      } else if (subdomain.startsWith('mobile.')) {
        subdomain = subdomain.substring('mobile.'.length);
      } else if (subdomain.startsWith('m.')) {
        subdomain = subdomain.substring('m.'.length);
      }
      if (_slugPattern.hasMatch(subdomain)) {
        return TenantResolution(
          slug: subdomain,
          url: buildFlottioUrl(subdomain),
        );
      }
      return null;
    }

    // Check if the user entered a plain client name (e.g. "cegelec")
    if (_slugPattern.hasMatch(lower)) {
      return TenantResolution(
        slug: lower,
        url: buildFlottioUrl(lower),
      );
    }

    // Fallback: check if the user entered an explicit full http/https URL (e.g. http://10.0.2.2:8084 for local dev)
    if (lower.startsWith('http://') || lower.startsWith('https://')) {
      final uri = Uri.tryParse(input);
      if (uri != null && uri.isAbsolute && uri.host.isNotEmpty) {
        final cleanUrl = input.endsWith('/') ? input.substring(0, input.length - 1) : input;
        return TenantResolution(
          slug: uri.host,
          url: cleanUrl,
          isCustomUrl: true,
        );
      }
    }

    return null;
  }

  /// Extracts a human-readable client slug from a stored URL.
  static String extractDisplaySlug(String? url, {String? savedSlug}) {
    if (savedSlug != null && savedSlug.trim().isNotEmpty) {
      return savedSlug.trim().toLowerCase();
    }
    if (url == null || url.trim().isEmpty) return '';
    final resolved = resolve(url);
    return resolved?.slug ?? url;
  }
}
