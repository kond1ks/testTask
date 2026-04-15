import 'package:flutter/material.dart';
import 'package:test_task_app/core/storage/app_storage.dart';
import 'package:test_task_app/features/onboarding/presentation/onboarding_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _resetSubscription(BuildContext context) async {
    await AppStorage.setSubscribed(false);
    if (!context.mounted) {
      return;
    }

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const OnboardingScreen()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;
    final List<({IconData icon, String title, String subtitle})> features =
        <({IconData icon, String title, String subtitle})>[
          (
            icon: Icons.insights_outlined,
            title: 'Персональные рекомендации',
            subtitle: 'Интеллектуальная подборка контента по вашим интересам',
          ),
          (
            icon: Icons.workspace_premium_outlined,
            title: 'Полный каталог',
            subtitle: 'Открыт доступ ко всем материалам без ограничений',
          ),
          (
            icon: Icons.sync_alt_rounded,
            title: 'Синхронизация прогресса',
            subtitle: 'Продолжайте с того же места на любом устройстве',
          ),
        ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ваш Premium'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Сбросить подписку',
            onPressed: () => _resetSubscription(context),
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: LinearGradient(
                colors: <Color>[
                  colorScheme.primary.withValues(alpha: 0.18),
                  colorScheme.secondary.withValues(alpha: 0.12),
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('Подписка активна', style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(
                  'Доступ ко всем функциям включен. Используйте максимум возможностей приложения.',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: const Color(0xFF4C5572),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          ...features.map(
            (({IconData icon, String title, String subtitle}) feature) =>
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      leading: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: colorScheme.primary.withValues(alpha: 0.12),
                        ),
                        child: Icon(feature.icon, color: colorScheme.primary),
                      ),
                      title: Text(feature.title),
                      subtitle: Text(feature.subtitle),
                    ),
                  ),
                ),
          ),
        ],
      ),
    );
  }
}
