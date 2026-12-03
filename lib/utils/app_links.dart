import 'package:url_launcher/url_launcher.dart';
import 'page_reload.dart';

class AppLinks {
  static const String supportEmail = 'info@cebindeneve.com';
  static const String adminEmail = 'ffatihanilir@gmail.com';

  static const String site = 'https://cebindeneve.com';
  static const String guides = '$site/rehber';
  static const String privacy = '$site/gizlilik';
  static const String terms = '$site/kosullar';
  static const String support = '$site/destek';
  static const String accountDeletion = '$site/hesap-silme';
  static const String playStore =
      'https://play.google.com/store/apps/details?id=com.cebindeneve.app';
  static const String shareText =
      'Ev alırken gerçek maliyeti Cebinden Eve ile hesaplayın: $site';
  static const String analyticsConsole =
      'https://console.firebase.google.com/project/cebinden-eve/analytics';
  static const String authConsole =
      'https://console.firebase.google.com/project/cebinden-eve/authentication/users';

  /// Firebase App Check (web) için reCAPTCHA Enterprise site anahtarı.
  /// Boşken App Check devre dışı kalır.
  static const String recaptchaSiteKey =
      '6Lc5mQAuAAAAAH5bsmT9Lz3BMJroTbg2SfoQp_cM';

  /// Metinler değişince artırılır; kullanıcılardan yeniden onay istenir.
  static const int legalVersion = 1;

  static Future<void> open(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  /// Site sayfalarını uygulamadan çıkmadan açar (Android Custom Tabs,
  /// iOS Safari görünümü). Açılamazsa dış tarayıcıya düşer.
  static Future<void> openInApp(String url) async {
    final uri = Uri.parse(url);
    try {
      if (await launchUrl(uri, mode: LaunchMode.inAppBrowserView)) return;
    } catch (_) {}
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  /// Web'de aynı sekmede siteye döner; mobil uygulamada bir şey yapmaz.
  static Future<void> openSite() async {
    goToUrl('$site/');
  }

  static Future<void> mail({String subject = 'Cebinden Eve destek'}) async {
    await launchUrl(
      Uri(
        scheme: 'mailto',
        path: supportEmail,
        query: 'subject=${Uri.encodeComponent(subject)}',
      ),
    );
  }
}
