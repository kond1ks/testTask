# Test Task App

Демонстрационное Flutter-приложение с онбордингом, экраном выбора подписки и домашним экраном активной подписки.

## Архитектура проекта

Проект организован по feature-first подходу:

- `app` - точка сборки приложения, корневая конфигурация, тема, корневая навигация.
- `core` - базовые инфраструктурные зависимости, переиспользуемые сервисы и хранилища.
- `features` - изолированные продуктовые модули по функциональности.

Такой подход упрощает масштабирование, тестирование и поддержку: каждая фича развивается независимо и не размывает ответственность по проекту.

## Структура папок

```text
lib/
  app/
    app.dart
    app_entry_point.dart
  core/
    storage/
      app_storage.dart
  features/
    home/
      presentation/
        home_screen.dart
    onboarding/
      domain/
        models/
          onboarding_page_data.dart
      presentation/
        onboarding_screen.dart
    paywall/
      domain/
        models/
          subscription_plan.dart
      presentation/
        paywall_screen.dart
        widgets/
          plan_card.dart
  main.dart
```

## Принципы, заложенные в структуру

- **Single Responsibility**: каждый слой отвечает только за свою область.
- **KISS**: минимальная сложность и простая навигация по коду.
- **Feature isolation**: UI и модели фичи расположены рядом.
- **Расширяемость**: новые фичи добавляются без затрагивания существующих.

## Запуск проекта

1. Установить Flutter SDK.
2. Установить зависимости:

   ```bash
   flutter pub get
   ```

3. Запустить приложение:

   ```bash
   flutter run
   ```

## Полезные команды

```bash
flutter analyze
flutter test
```
