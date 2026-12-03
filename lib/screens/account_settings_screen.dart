import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/homes_provider.dart';
import '../theme/app_theme.dart';

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  static String _providerLabel(String? provider) {
    switch (provider) {
      case 'google.com':
        return 'Google';
      case 'apple.com':
        return 'Apple';
      case 'password':
        return 'E-posta ve şifre';
      default:
        return '—';
    }
  }

  Future<void> _deleteAccount(BuildContext context) async {
    final auth = context.read<AuthProvider>();
    final homes = context.read<HomesProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    final password = await showDialog<String>(
      context: context,
      builder: (_) => _DeleteDialog(
        askPassword: auth.usesPassword,
        providerLabel: _providerLabel(auth.signInProvider),
      ),
    );
    if (password == null) return;

    final result = await auth.deleteAccount(
      password: password.isEmpty ? null : password,
    );
    if (result == DeleteAccountResult.cancelled) return;
    if (result == DeleteAccountResult.deleted) {
      homes.setCloudMode(false);
      navigator.pop();
      messenger.showSnackBar(
        const SnackBar(content: Text('Hesabınız ve tüm verileriniz silindi.')),
      );
      return;
    }
    messenger.showSnackBar(
      SnackBar(content: Text(auth.errorMessage ?? 'Hesap silinemedi.')),
    );
    auth.clearError();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final sectionStyle = GoogleFonts.outfit(
      fontSize: 13,
      fontWeight: FontWeight.w600,
      color: AppColors.muted,
    );
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Hesap ayarları'),
        titleTextStyle: GoogleFonts.fraunces(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.forest,
        ),
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.forest,
        elevation: 0,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text('HESAP BİLGİLERİ', style: sectionStyle),
              const SizedBox(height: 4),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.mail_outline_rounded,
                    color: AppColors.forest),
                title: const Text('E-posta'),
                subtitle: Text(auth.user?.email ?? '—'),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.verified_user_outlined,
                    color: AppColors.forest),
                title: const Text('Giriş yöntemi'),
                subtitle: Text(_providerLabel(auth.signInProvider)),
              ),
              const SizedBox(height: 28),
              Text('HESABI KAPAT', style: sectionStyle),
              const SizedBox(height: 4),
              Text(
                'Hesabınızı silerseniz e-posta adresiniz ve kaydettiğiniz tüm evler kalıcı olarak silinir.',
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: AppColors.muted,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 4),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.delete_forever_outlined,
                    color: AppColors.coral),
                title: Text(
                  'Hesabımı sil',
                  style: GoogleFonts.outfit(
                    fontSize: 15,
                    color: AppColors.coral,
                  ),
                ),
                onTap: () => _deleteAccount(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Onaylanırsa şifreyi (e-posta hesabı) ya da boş string döndürür.
class _DeleteDialog extends StatefulWidget {
  final bool askPassword;
  final String providerLabel;

  const _DeleteDialog({required this.askPassword, required this.providerLabel});

  @override
  State<_DeleteDialog> createState() => _DeleteDialogState();
}

class _DeleteDialogState extends State<_DeleteDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Hesabınız silinsin mi?'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hesabınız, e-posta adresiniz ve kaydettiğiniz tüm evler kalıcı olarak silinir. Bu işlem geri alınamaz.',
          ),
          if (widget.askPassword) ...[
            const SizedBox(height: 16),
            TextField(
              controller: _controller,
              obscureText: true,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Onay için şifreniz',
                border: OutlineInputBorder(),
              ),
            ),
          ] else ...[
            const SizedBox(height: 12),
            Text(
              'Güvenlik için ${widget.providerLabel} hesabınızla tekrar doğrulama istenecek.',
              style: const TextStyle(fontSize: 13),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Vazgeç'),
        ),
        TextButton(
          style: TextButton.styleFrom(foregroundColor: AppColors.coral),
          onPressed: () {
            if (widget.askPassword && _controller.text.isEmpty) return;
            Navigator.pop(context, _controller.text);
          },
          child: const Text('Kalıcı olarak sil'),
        ),
      ],
    );
  }
}
