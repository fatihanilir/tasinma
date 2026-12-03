import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../providers/auth_provider.dart';
import '../providers/homes_provider.dart';
import '../screens/account_settings_screen.dart';
import '../screens/admin_screen.dart';
import '../screens/auth_screen.dart';
import '../screens/support_screen.dart';
import '../services/ads_service.dart';
import '../theme/app_theme.dart';
import '../utils/app_links.dart';

Future<void> showAccountSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.bg,
    showDragHandle: true,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => const _AccountSheet(),
  );
}

class _AccountSheet extends StatelessWidget {
  const _AccountSheet();

  void _push(BuildContext context, Widget screen, {bool dialog = false}) {
    final navigator = Navigator.of(context);
    navigator.pop();
    navigator.push(
      MaterialPageRoute(builder: (_) => screen, fullscreenDialog: dialog),
    );
  }

  Future<void> _signOut(BuildContext context) async {
    final auth = context.read<AuthProvider>();
    final homes = context.read<HomesProvider>();
    final navigator = Navigator.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Çıkış yapılsın mı?'),
        content: const Text(
          'Kaydettiğiniz evler hesabınızda kalır; tekrar giriş yaptığınızda görürsünüz.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Vazgeç'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Çıkış yap'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    navigator.pop();
    await auth.signOut();
    homes.setCloudMode(false);
  }

  Future<void> _share(BuildContext context) async {
    final box = context.findRenderObject() as RenderBox?;
    await SharePlus.instance.share(
      ShareParams(
        text: AppLinks.shareText,
        sharePositionOrigin:
            box == null ? null : box.localToGlobal(Offset.zero) & box.size,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final isMobile = !kIsWeb;
    final isAndroid = isMobile && defaultTargetPlatform == TargetPlatform.android;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(8, 0, 8, 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Text(
                auth.isAuthenticated
                    ? (auth.user?.email ?? 'Hesabım')
                    : 'Misafir olarak kullanıyorsunuz',
                style: GoogleFonts.outfit(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.forest,
                ),
              ),
            ),
            if (!auth.isAuthenticated)
              _Item(
                icon: Icons.login_rounded,
                label: 'Giriş yap / Kayıt ol',
                onTap: () => _push(context, const AuthScreen(), dialog: true),
              ),
            if (auth.isAuthenticated)
              _Item(
                icon: Icons.manage_accounts_outlined,
                label: 'Hesap ayarları',
                onTap: () => _push(context, const AccountSettingsScreen()),
              ),
            if (auth.isAdmin)
              _Item(
                icon: Icons.dashboard_outlined,
                label: 'Yönetim paneli',
                onTap: () => _push(context, const AdminScreen()),
              ),
            _Item(
              icon: Icons.menu_book_outlined,
              label: 'Ev alım rehberleri',
              onTap: () => AppLinks.openInApp(AppLinks.guides),
            ),
            _Item(
              icon: Icons.support_agent_rounded,
              label: 'Destek ve geri bildirim',
              onTap: () => _push(context, const SupportScreen()),
            ),
            _Item(
              icon: Icons.privacy_tip_outlined,
              label: 'Gizlilik Politikası',
              onTap: () => AppLinks.openInApp(AppLinks.privacy),
            ),
            _Item(
              icon: Icons.description_outlined,
              label: 'Kullanım Koşulları',
              onTap: () => AppLinks.openInApp(AppLinks.terms),
            ),
            FutureBuilder<bool>(
              future: AdsService.privacyOptionsRequired,
              builder: (context, snap) => snap.data == true
                  ? _Item(
                      icon: Icons.tune_rounded,
                      label: 'Reklam gizlilik ayarları',
                      onTap: AdsService.showPrivacyOptions,
                    )
                  : const SizedBox.shrink(),
            ),
            if (isMobile)
              Builder(
                builder: (itemContext) => _Item(
                  icon: Icons.share_outlined,
                  label: 'Uygulamayı paylaş',
                  onTap: () => _share(itemContext),
                ),
              ),
            if (isAndroid)
              _Item(
                icon: Icons.star_outline_rounded,
                label: 'Uygulamayı değerlendir',
                onTap: () => AppLinks.open(AppLinks.playStore),
              ),
            if (auth.isAuthenticated) ...[
              const Divider(indent: 16, endIndent: 16),
              _Item(
                icon: Icons.logout_rounded,
                label: 'Çıkış yap',
                onTap: () => _signOut(context),
              ),
            ],
            if (isMobile) const _VersionLabel(),
          ],
        ),
      ),
    );
  }
}

class _VersionLabel extends StatelessWidget {
  const _VersionLabel();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PackageInfo>(
      future: PackageInfo.fromPlatform(),
      builder: (context, snap) {
        final info = snap.data;
        if (info == null) return const SizedBox(height: 8);
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Text(
            'Sürüm ${info.version} (${info.buildNumber})',
            style: GoogleFonts.outfit(fontSize: 12, color: AppColors.muted),
          ),
        );
      },
    );
  }
}

class _Item extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _Item({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.ink),
      title: Text(
        label,
        style: GoogleFonts.outfit(fontSize: 15, color: AppColors.ink),
      ),
      onTap: onTap,
    );
  }
}
