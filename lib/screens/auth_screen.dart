import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../utils/app_links.dart';

class AuthScreen extends StatefulWidget {
  final bool forSave;
  final VoidCallback? onSuccess;

  const AuthScreen({
    super.key,
    this.forSave = false,
    this.onSuccess,
  });

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _showEmailForm = false;
  bool _isRegister = false;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSuccess(bool ok) async {
    if (!ok || !mounted) return;
    widget.onSuccess?.call();
    if (Navigator.canPop(context)) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.bgGradient),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo → cebindeneve.com ana sayfası
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: AppLinks.openSite,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(18),
                          child: Image.asset(
                            'assets/logo.png',
                            width: 72,
                            height: 72,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Cebinden Eve',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.fraunces(
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                        color: AppColors.forest,
                        letterSpacing: -0.03 * 32,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'İlandaki fiyatı değil, hesabınızdan çıkması gereken gerçek maliyeti hesaplayın.\n'
                      'Sürpriz giderlerle karşılaşmamak ve bütçenizi doğru planlamak için yanınızdayız.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(
                        fontSize: 15,
                        color: AppColors.muted,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 36),
                    Consumer<AuthProvider>(
                      builder: (context, auth, _) {
                        if (auth.isLoading) {
                          return const Padding(
                            padding: EdgeInsets.all(24),
                            child: CircularProgressIndicator(
                              color: AppColors.forest,
                            ),
                          );
                        }

                        return Column(
                          children: [
                            ConsentCheckbox(
                              value: auth.consentChecked,
                              onChanged: auth.setConsentChecked,
                            ),
                            const SizedBox(height: 16),
                            if (!_showEmailForm) ...[
                              if (auth.isAppleSignInAvailable) ...[
                                _SignInButton(
                                  label: 'Apple ile devam et',
                                  icon: Icons.apple,
                                  backgroundColor: Colors.black,
                                  textColor: Colors.white,
                                  onTap: () async {
                                    final ok = await auth.signInWithApple();
                                    await _handleSuccess(ok);
                                  },
                                ),
                                const SizedBox(height: 12),
                              ],
                              _SignInButton(
                                label: 'Google ile devam et',
                                icon: Icons.g_mobiledata_rounded,
                                backgroundColor: Colors.white,
                                textColor: AppColors.ink,
                                onTap: () async {
                                  final ok = await auth.signInWithGoogle();
                                  await _handleSuccess(ok);
                                },
                              ),
                              const SizedBox(height: 12),
                              _SignInButton(
                                label: 'E-posta ile devam et',
                                icon: Icons.mail_outline_rounded,
                                backgroundColor: AppColors.forest,
                                textColor: Colors.white,
                                onTap: () => setState(() => _showEmailForm = true),
                              ),
                              const SizedBox(height: 20),
                              TextButton(
                                onPressed: () async {
                                  await auth.continueAsGuest();
                                  if (!mounted) return;
                                  // Üstten "Giriş" ile açıldıysa ekranı kapat
                                  if (Navigator.canPop(context)) {
                                    Navigator.pop(context, false);
                                  }
                                },
                                child: Text(
                                  'Hesapsız devam et',
                                  style: GoogleFonts.outfit(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.forest2,
                                  ),
                                ),
                              ),
                            ] else ...[
                              TextField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                decoration: const InputDecoration(
                                  labelText: 'E-posta',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                              const SizedBox(height: 12),
                              TextField(
                                controller: _passwordController,
                                obscureText: true,
                                decoration: const InputDecoration(
                                  labelText: 'Şifre',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                              const SizedBox(height: 16),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    final email = _emailController.text.trim();
                                    final password = _passwordController.text;
                                    if (email.isEmpty || password.isEmpty) {
                                      return;
                                    }
                                    final ok = _isRegister
                                        ? await auth.registerWithEmail(email, password)
                                        : await auth.signInWithEmail(email, password);
                                    await _handleSuccess(ok);
                                  },
                                  child: Text(_isRegister ? 'Kayıt ol' : 'Giriş yap'),
                                ),
                              ),
                              TextButton(
                                onPressed: () => setState(() => _isRegister = !_isRegister),
                                child: Text(
                                  _isRegister
                                      ? 'Zaten hesabın var mı? Giriş yap'
                                      : 'Hesabın yok mu? Kayıt ol',
                                ),
                              ),
                              TextButton(
                                onPressed: () => setState(() => _showEmailForm = false),
                                child: const Text('Geri'),
                              ),
                            ],
                            if (auth.errorMessage != null) ...[
                              const SizedBox(height: 12),
                              Text(
                                auth.errorMessage!,
                                style: GoogleFonts.outfit(
                                  color: AppColors.coral,
                                  fontSize: 13,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 32),
                    Text(
                      'Hesaplamalarınızı kaydetmek için giriş yapabilirsiniz.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: AppColors.muted,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ConsentCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const ConsentCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final base = GoogleFonts.outfit(
      fontSize: 13,
      color: AppColors.ink,
      height: 1.45,
    );
    final link = base.copyWith(
      color: AppColors.forest,
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.underline,
    );
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChanged(!value),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 28,
            height: 24,
            child: Checkbox(
              value: value,
              activeColor: AppColors.forest,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
              onChanged: (v) => onChanged(v ?? false),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: base,
                children: [
                  TextSpan(
                    text: 'Gizlilik Politikası',
                    style: link,
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => AppLinks.openInApp(AppLinks.privacy),
                  ),
                  const TextSpan(text: ' ve '),
                  TextSpan(
                    text: 'Kullanım Koşulları',
                    style: link,
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => AppLinks.openInApp(AppLinks.terms),
                  ),
                  const TextSpan(text: '\'nı okudum, onaylıyorum.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SignInButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onTap;

  const _SignInButton({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.line),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 22, color: textColor),
              const SizedBox(width: 10),
              Text(
                label,
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
