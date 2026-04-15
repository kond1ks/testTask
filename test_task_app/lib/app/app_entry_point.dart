import 'package:flutter/material.dart';
import 'package:test_task_app/core/storage/app_storage.dart';
import 'package:test_task_app/features/home/presentation/home_screen.dart';
import 'package:test_task_app/features/onboarding/presentation/onboarding_screen.dart';

class AppEntryPoint extends StatefulWidget {
  const AppEntryPoint({super.key});

  @override
  State<AppEntryPoint> createState() => _AppEntryPointState();
}

class _AppEntryPointState extends State<AppEntryPoint> {
  late final Future<bool> _subscriptionFuture;

  @override
  void initState() {
    super.initState();
    _subscriptionFuture = AppStorage.isSubscribed().timeout(
      const Duration(seconds: 3),
      onTimeout: () => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _subscriptionFuture,
      builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const Icon(
                      Icons.error_outline,
                      size: 42,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Не удалось загрузить состояние подписки. Повторите запуск.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.data == true) {
          return const HomeScreen();
        }

        return const OnboardingScreen();
      },
    );
  }
}
