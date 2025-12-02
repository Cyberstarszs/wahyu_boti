import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/primary_button.dart';

class OrderStatusPage extends StatelessWidget {
  const OrderStatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => context.pop(),
        ),
        title: const Text('Status Pesanan'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.l),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _StatusRow(
              isDone: true,
              time: '16:00',
              title: 'Pesanan diterima',
              subtitle: 'Restoran menerima pesananmu',
            ),
            const SizedBox(height: AppSpacing.s),
            const _StatusRow(
              isDone: true,
              time: '16:15',
              title: 'Sedang diproses',
              subtitle: 'Pesanan sedang dimasak',
            ),
            const SizedBox(height: AppSpacing.s),
            const _StatusRow(
              isDone: true,
              time: '16:35',
              title: 'Diambil kurir',
              subtitle: 'Driver membawa pesananmu',
            ),
            const SizedBox(height: AppSpacing.s),
            const _StatusRow(
              isDone: false,
              time: '--:--',
              title: 'Pesanan tiba',
              subtitle: 'Pesanan akan segera sampai',
            ),
            const Spacer(),
            PrimaryButton(
              label: 'Beri Ulasan',
              onPressed: () => context.push('/review'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusRow extends StatelessWidget {
  final bool isDone;
  final String time;
  final String title;
  final String subtitle;

  const _StatusRow({
    required this.isDone,
    required this.time,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDone ? Colors.green : AppColors.textGrey;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          time,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textGrey,
          ),
        ),
        const SizedBox(width: AppSpacing.m),
        Icon(
          isDone ? Icons.check_circle : Icons.radio_button_unchecked,
          color: color,
        ),
        const SizedBox(width: AppSpacing.m),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textGrey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
