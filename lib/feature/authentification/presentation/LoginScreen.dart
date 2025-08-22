import 'package:flutter/material.dart';
import 'package:mama_mia/core/viewModel/LanguagesViewModel.dart';
import 'package:mama_mia/routes/AppRoutes.dart';
import 'package:provider/provider.dart';
import '../../../../shared/widgets/InputField.dart';
import '../../../l10n/app_localizations.dart';
import '../viewModel/loginViewModel.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isLoading = false;
  bool _rememberMe = false;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic),
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {

    final vm = context.watch<LoginViewModel>();

    final provider = Provider.of<LanguagesViewModel>(context);
    return Material(
        child: Stack(
          children: [
            // Fond noir qui s'étend sur tout l'écran
            Positioned.fill(
              child: Container(
                color: Colors.black,
              ),
            ),SafeArea(
              child:AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    return FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Container(
                          width: double.infinity,
                          height: double.infinity,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Center(
                                child: Column(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Image.asset('assets/images/Logo.png',
                                        width: 130,
                                      ),
                                    ),
                                    Text(
                                      AppLocalizations.of(context)!.welcomeBack,
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontSize: 32,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      AppLocalizations.of(context)!.signInMessage,
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        color: Colors.white,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 28),

                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(40),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).colorScheme.background,
                                    borderRadius: BorderRadius.circular(40),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.05),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: SingleChildScrollView(
                                  padding: const EdgeInsets.all(0.0),
                                    child: Form(
                                      key: _formKey,
                                      child: Column(
                                        children: [
                                          Row(
                                            children: [

                                            Expanded(child: Text(AppLocalizations.of(context)!.changeAppLanguage)),
                                              DropdownButton<String>(
                                                value: provider.locale.languageCode,
                                                items: [
                                                  DropdownMenuItem(value: 'en', child: Row(
                                                    children: [

                                                      const Text("🇬🇧", style: TextStyle(fontSize: 16)),
                                                      const SizedBox(width: 8),
                                                      Text(
                                                          "English",
                                                        style:Theme.of(context).textTheme.titleSmall?.copyWith(
                                                            fontWeight: FontWeight.w600,
                                                            color: Theme.of(context).colorScheme.onBackground,
                                                            ),
                                                      ),
                                                    ],
                                                  )),
                                                  DropdownMenuItem(value: 'fr', child: Row(
                                                    children: [
                                                      const Text("🇫🇷", style: TextStyle(fontSize: 16)),
                                                      const SizedBox(width: 8),
                                                      Text(
                                                          "Français",
                                                          style:Theme.of(context).textTheme.titleSmall?.copyWith(
                                                            fontWeight: FontWeight.w600,
                                                            color: Theme.of(context).colorScheme.onBackground,
                                                          ),
                                                      ),
                                                    ],
                                                  )),
                                                  DropdownMenuItem(value: 'ar', child: Row(
                                                    children: [

                                                      const Text("🇹🇳", style: TextStyle(fontSize: 16)),
                                                      const SizedBox(width: 8),
                                                      Text(
                                                        "العربية",
                                                          style:Theme.of(context).textTheme.titleSmall?.copyWith(
                                                            fontWeight: FontWeight.w600,
                                                            color: Theme.of(context).colorScheme.onBackground,
                                                          ),
                                                      ),
                                                    ],
                                                  )),
                                                ],
                                                onChanged: (value) {
                                                  if (value != null) {
                                                    provider.changeLocale(value);
                                                  }
                                                },
                                              ),
                                            ],
                                          ),
                                          InputField(
                                            controller: _emailController,
                                            label: AppLocalizations.of(context)!.email,
                                            hint: AppLocalizations.of(context)!.enterYourEmail,
                                            prefixIcon: Icons.email_outlined,
                                            keyboardType: TextInputType.emailAddress,
                                            validator: _validateEmail,
                                          ),
                                          const SizedBox(height: 20),
                                          InputField(
                                            controller: _passwordController,
                                            label: AppLocalizations.of(context)!.password,
                                            hint: AppLocalizations.of(context)!.enterYourPassword,
                                            prefixIcon: Icons.lock_outline,
                                            isPassword: true,
                                            validator: _validatePassword,
                                          ),

                                          const SizedBox(height: 16),

                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Checkbox(
                                                    value: _rememberMe,
                                                    onChanged: (value) {
                                                      setState(() {
                                                        _rememberMe = value ?? false;
                                                      });
                                                    },
                                                    activeColor: Theme.of(context).colorScheme.primary,
                                                  ),
                                                  Text(
                                                    AppLocalizations.of(context)!.rememberMe,
                                                    style: Theme.of(context).textTheme.bodySmall,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),

                                          const SizedBox(height: 16),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [

                                              Icon(Icons.info,color:Theme.of(context).colorScheme.surfaceTint),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: Text(
                                                  AppLocalizations.of(context)!.oublierPassword,
                                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                    color: Theme.of(context).colorScheme.surfaceTint
                                                  ),
                                                ),
                                              ),

                                            ],
                                          ),
                                          const SizedBox(height: 16),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [

                                              Icon(Icons.warning,color:Theme.of(context).colorScheme.error),
                                              const SizedBox(width: 12),
                                              Expanded(
                                                child: Text(
                                                  AppLocalizations.of(context)!.privateAccount,
                                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                                      color: Theme.of(context).colorScheme.error
                                                  ),
                                                ),
                                              ),

                                            ],
                                          ),


                                          const SizedBox(height: 16),

                                          SizedBox(
                                            width: double.infinity,
                                            height: 56,
                                            child: ElevatedButton(
                                              onPressed: vm.isLoading ? null : () {

                                                Navigator.pushReplacementNamed(context, AppRoutes.mainPage);
                                                /*if (_formKey.currentState!.validate()) {
                                                  vm.login(
                                                      _emailController.text,
                                                      _passwordController.text,
                                                      onSuccess: (String token) {
                                                        String role = JwtUtils.extractRoleFromToken(token);
                                                        print("Role: $role");
                                                        if(role.contains('CUSTOMER'))
                                                          Navigator.pushReplacementNamed(context, '/loading');
                                                        else if(role.contains('RESTAURANT'))
                                                          Navigator.pushReplacementNamed(context, '/restaurant/loading');
                                                      }
                                                  );
                                                }*/
                                              },
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor: Theme.of(context).colorScheme.primary,
                                                foregroundColor: Colors.white,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(16),
                                                ),
                                                elevation: 0,
                                                shadowColor: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                                              ),
                                              child: vm.isLoading
                                                  ? SizedBox(
                                                height: 24,
                                                width: 24,
                                                child: CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                  valueColor: AlwaysStoppedAnimation<Color>(Theme.of(context).colorScheme.primary),
                                                ),
                                              )
                                                  : Text(
                                                AppLocalizations.of(context)!.signIn,
                                                style: TextStyle(
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Text(
                                            vm.message,
                                            style: TextStyle(
                                              color: vm.isError ? Colors.red : Colors.green,
                                              fontSize: 14,
                                            ),
                                          ),

                                          const SizedBox(height: 16),


                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        )
    );
  }

  Widget _buildSocialButton(String text, IconData icon, VoidCallback onPressed) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        side: BorderSide(color: Colors.grey.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 8),
          Text(text),
        ],
      ),
    );
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your email';
    }
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }
}