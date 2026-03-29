import 'package:flutter/material.dart';

import '../../../core/l10n/app_strings.dart';

class CoachScreen extends StatelessWidget {
  const CoachScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(strings.t('coach'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _Bubble(
            message: 'Hom nay ban thay the nao? Chung ta co the giam cuong do neu can.',
            isMe: false,
          ),
          _Bubble(
            message: 'Toi hoi met, nhung van muon tap 20 phut.',
            isMe: true,
          ),
          _Bubble(
            message: 'Tuyet voi. Ke hoach de xuat: squat nhe, plank va di bo nhanh.',
            isMe: false,
          ),
        ],
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.message, required this.isMe});

  final String message;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 320),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isMe
              ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.18)
              : Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(message),
      ),
    );
  }
}
