import 'package:flutter/material.dart';

/// Onboarding screen for new wallet creation and microphone permission grant.
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Slotline Setup')),
      body: Center(
        child: Semantics(
          label:
              'Onboarding screen to create call wallet and configure permissions',
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const Icon(Icons.security, size: 64),
              const SizedBox(height: 16),
              const Text(
                'Encrypted Calls on Solana',
                style: TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {},
                child: const Text('Create Call Wallet'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
