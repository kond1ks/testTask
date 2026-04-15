import 'package:flutter/material.dart';
import 'package:test_task_app/core/storage/app_storage.dart';
import 'package:test_task_app/features/home/presentation/home_screen.dart';
import 'package:test_task_app/features/paywall/domain/models/subscription_plan.dart';
import 'package:test_task_app/features/paywall/presentation/widgets/plan_card.dart';

class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  SubscriptionPlan _selectedPlan = SubscriptionPlan.year;
  bool _isProcessing = false;

  Future<void> _purchase() async {
    setState(() => _isProcessing = true);

    await Future<void>.delayed(const Duration(milliseconds: 900));
    await AppStorage.setSubscribed(true);

    if (!mounted) {
      return;
    }

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Подписка')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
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
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: colorScheme.primary.withValues(alpha: 0.14),
                      ),
                      child: Icon(
                        Icons.bolt_rounded,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text('Выберите план', style: theme.textTheme.headlineSmall),
                    const SizedBox(height: 8),
                    Text(
                      'Годовой тариф дает максимум выгоды и полный доступ ко всем возможностям.',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: const Color(0xFF4D5675),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              PlanCard(
                title: 'Месяц',
                price: '299 ₽ / мес',
                subtitle: 'Гибкий доступ для старта',
                isSelected: _selectedPlan == SubscriptionPlan.month,
                onTap: () =>
                    setState(() => _selectedPlan = SubscriptionPlan.month),
              ),
              const SizedBox(height: 12),
              PlanCard(
                title: 'Год',
                price: '1990 ₽ / год',
                subtitle: 'Экономия 45% по сравнению с помесячной оплатой',
                badgeText: 'Лучший выбор',
                isSelected: _selectedPlan == SubscriptionPlan.year,
                onTap: () =>
                    setState(() => _selectedPlan = SubscriptionPlan.year),
              ),
              const Spacer(),
              Text(
                'Подписка продлевается автоматически. Отмена в любой момент.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: const Color(0xFF66708F),
                ),
              ),
              const SizedBox(height: 14),
              DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: <Color>[
                      colorScheme.primary,
                      colorScheme.primary.withValues(alpha: 0.85),
                    ],
                  ),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: colorScheme.primary.withValues(alpha: 0.28),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: FilledButton(
                  onPressed: _isProcessing ? null : _purchase,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                  ),
                  child: Text(_isProcessing ? 'Обрабатываем...' : 'Продолжить'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
