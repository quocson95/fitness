import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_strings.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = AppStrings.of(context);
    final locale = ref.watch(appLocaleProvider);

    return Scaffold(
      appBar: AppBar(title: Text(strings.t('profile'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.person_outline)),
              title: Text('Nguyen Linh'),
              subtitle: Text('Goal: Fat loss + Toning'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.language_outlined),
              title: Text(strings.t('toggleLanguage')),
              subtitle: Text(locale.languageCode == 'vi' ? 'Tieng Viet' : 'English'),
              trailing: Switch(
                value: locale.languageCode == 'en',
                onChanged: (enabled) {
                  ref.read(appLocaleProvider.notifier).state =
                      enabled ? const Locale('en') : const Locale('vi');
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
