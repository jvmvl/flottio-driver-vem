import 'package:flutter_test/flutter_test.dart';
import 'package:traccar_manager/tenant_config.dart';

void main() {
  group('TenantConfig.resolve (Flottio Driver)', () {
    test('resolves plain client name like cegelec to https://driver.cegelec.flottio.com', () {
      final result = TenantConfig.resolve('cegelec');
      expect(result, isNotNull);
      expect(result!.slug, 'cegelec');
      expect(result.url, 'https://driver.cegelec.flottio.com');
      expect(result.isCustomUrl, isFalse);
    });

    test('normalizes uppercase and whitespace around client name', () {
      final result = TenantConfig.resolve('  CeGeLeC  ');
      expect(result, isNotNull);
      expect(result!.slug, 'cegelec');
      expect(result.url, 'https://driver.cegelec.flottio.com');
    });

    test('extracts client slug when user enters partial or full Flottio domain', () {
      final fromSubdomain = TenantConfig.resolve('cegelec.flottio.com');
      expect(fromSubdomain?.slug, 'cegelec');
      expect(fromSubdomain?.url, 'https://driver.cegelec.flottio.com');

      final fromDriverDomain = TenantConfig.resolve('driver.cegelec.flottio.com');
      expect(fromDriverDomain?.slug, 'cegelec');
      expect(fromDriverDomain?.url, 'https://driver.cegelec.flottio.com');

      final fromLegacyMobileDomain = TenantConfig.resolve('mobile.cegelec.flottio.com');
      expect(fromLegacyMobileDomain?.slug, 'cegelec');
      expect(fromLegacyMobileDomain?.url, 'https://driver.cegelec.flottio.com');

      final fromFullHttps = TenantConfig.resolve('https://driver.cegelec.flottio.com/login');
      expect(fromFullHttps?.slug, 'cegelec');
      expect(fromFullHttps?.url, 'https://driver.cegelec.flottio.com');
    });

    test('supports custom local dev URLs such as http://10.0.2.2:8084', () {
      final localDev = TenantConfig.resolve('http://10.0.2.2:8084/');
      expect(localDev, isNotNull);
      expect(localDev!.url, 'http://10.0.2.2:8084');
      expect(localDev.isCustomUrl, isTrue);
    });

    test('provides fixed default tenant "vem" -> https://driver.vem.flottio.com', () {
      final fallback = TenantConfig.defaultTenant;
      expect(fallback.slug, 'vem');
      expect(fallback.url, 'https://driver.vem.flottio.com');
      expect(fallback.isCustomUrl, isFalse);
    });

    test('rejects empty or invalid client names', () {
      expect(TenantConfig.resolve(''), isNull);
      expect(TenantConfig.resolve('   '), isNull);
      expect(TenantConfig.resolve('-invalid-'), isNull);
      expect(TenantConfig.resolve('invalid space'), isNull);
    });
  });
}
