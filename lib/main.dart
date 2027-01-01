import 'dart:io';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const RedirectApp());

class RedirectApp extends StatelessWidget {
  const RedirectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MovedScreen(),
    );
  }
}

class MovedScreen extends StatelessWidget {
  const MovedScreen({super.key});

  static const iosUrl = 'https://apps.apple.com/lk/app/good-guys/id6840840818';
  static const androidUrl =
      'https://play.google.com/store/apps/details?id=com.goodguys.com';

  Future<void> _openStore() async {
    await launchUrl(
      Uri.parse(Platform.isIOS ? iosUrl : androidUrl),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'We have a new app',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              const Text(
                'This app is no longer supported. Download the new Good Guys app to continue booking.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 32),
              FilledButton(
                onPressed: _openStore,
                child: const Text('Get the new app'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
