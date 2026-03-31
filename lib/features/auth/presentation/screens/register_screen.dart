import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:localsphere/core/common/widgets/background_painter.dart';
import 'package:localsphere/core/common/widgets/glass_button.dart';
import 'package:localsphere/core/common/widgets/premium_background_painter.dart';
import 'package:localsphere/core/theme/app_theme.dart';
import 'package:localsphere/features/auth/domain/entities/user_entity.dart';
import '../../../../core/common/widgets/custom_text_field.dart';
import '../bloc/auth_bloc.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _businessNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _businessNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Get the selected role from BLoC state
    final authState = context.watch<AuthBloc>().state;
    final UserRole selectedRole = (authState is Unauthenticated)
        ? authState.selectedRole
        : UserRole.buyer;

    final isBusiness = selectedRole == UserRole.business;

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: BackgroundPainter(color: theme.colorScheme.primary), // Use rose blob
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: AnimationLimiter(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: AnimationConfiguration.toStaggeredList(
                      duration: const Duration(milliseconds: 500),
                      childAnimationBuilder: (widget) => SlideAnimation(
                        horizontalOffset: 50.0,
                        child: FadeInAnimation(child: widget),
                      ),
                      children: [
                        Text(
                          isBusiness ? "Register Business 🏢" : "Join LocalSphere 👋",
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          isBusiness
                              ? "Setup your digital storefront globally."
                              : "Start discovering local gems near you.",
                          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600),
                        ),
                        const SizedBox(height: 40),

                        // Dynamic Fields based on Role
                        if (isBusiness) ...[
                          CustomTextField(
                            controller: _businessNameController,
                            label: "Business Name",
                            hint: "e.g., Central Grocery",
                            prefixIcon: Icons.storefront_rounded,
                          ),
                          const SizedBox(height: 20),
                        ],

                        CustomTextField(
                          controller: _nameController,
                          label: isBusiness ? "Owner's Full Name" : "Full Name",
                          hint: "John Doe",
                          prefixIcon: Icons.person_outline_rounded,
                        ),
                        const SizedBox(height: 20),

                        CustomTextField(
                          controller: _emailController,
                          label: "Email Address",
                          hint: "you@example.com",
                          prefixIcon: Icons.mail_outline_rounded,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 20),

                        CustomTextField(
                          controller: _passwordController,
                          label: "Password",
                          hint: "••••••••",
                          prefixIcon: Icons.lock_outline_rounded,
                          isPassword: true,
                        ),
                        const SizedBox(height: 40),

                        GlassButton(
                          text: isBusiness ? "Register Shop" : "Sign Up",
                          onPressed: () {
                            // TODO: Trigger Registration Event
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}