import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/primary_button.dart';

class ReviewThankyouPage extends StatelessWidget {
  const ReviewThankyouPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close, size: 20),
          onPressed: () => context.go('/home'),
        ),
        title: const Text('Terima Kasih'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.l),
        child: Column(
          children: [
            const Spacer(),
            const Icon(
              Icons.check_circle,
              size: 80,
              color: AppColors.primaryRed,
            ),
            const SizedBox(height: AppSpacing.m),
            const Text(
              'Reviewmu sudah terkirim!',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.s),
            const Text(
              'Terima kasih sudah membantu Tok Patok menjadi lebih baik.',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textGrey,
              ),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            PrimaryButton(
              label: 'Kembali ke Beranda',
              onPressed: () => context.go('/home'),
            ),
          ],
        ),
      ),
    );
  }
}
