import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:localsphere/core/utils/responsive_helper.dart';
import '../bloc/auth_bloc.dart';
import '../../domain/entities/user_entity.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(),
              const Text(
                "Welcome to\nLocalSphere",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                "Connect with your neighborhood like never before.",
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const Spacer(),
              _RoleCard(
                title: "I want to Buy",
                subtitle: "Discover local shops and tutors",
                icon: Icons.shopping_bag_outlined,
                role: UserRole.buyer,
              ),
              const SizedBox(height: 16),
              _RoleCard(
                title: "I want to Sell",
                subtitle: "List products or services locally",
                icon: Icons.storefront_outlined,
                role: UserRole.business,
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  // Navigate to Login/Register screen
                  context.push('/login');
                },
                child: const Text("Continue"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String title, subtitle;
  final IconData icon;
  final UserRole role;

  const _RoleCard({required this.title, required this.subtitle, required this.icon, required this.role});

  @override
  Widget build(BuildContext context) {
    final isSelected = context.watch<AuthBloc>().state is Unauthenticated &&
        (context.watch<AuthBloc>().state as Unauthenticated).selectedRole == role;

    return GestureDetector(
      onTap: () => context.read<AuthBloc>().add(ToggleRole(role)),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).colorScheme.primary.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey.shade200,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 32, color: isSelected ? Theme.of(context).colorScheme.primary : Colors.grey),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 14)),
                ],
              ),
            ),
            if (isSelected) const Icon(Icons.check_circle, color: Color(0xFF6366F1)),
          ],
        ),
      ),
    );
  }
}
