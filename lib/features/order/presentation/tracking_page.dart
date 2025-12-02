import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/primary_button.dart';

class TrackingPage extends StatelessWidget {
  const TrackingPage({super.key});

  @override
  Widget build(BuildContext context) {
    const address = 'Jl. Raya Larangan Badung Palengan';
    const mapUrl =
        'https://maps.googleapis.com/maps/api/staticmap?center=Jl.+Raya+Larangan+Badung+Palengan&zoom=15&size=600x300&markers=color:red%7CJl.+Raya+Larangan+Badung+Palengan&key=YOUR_API_KEY';

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          onPressed: () => context.pop(),
        ),
        title: const Text('Lacak Pesanan'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.l),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: Colors.grey[200],
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.network(
                mapUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) {
                  return Container(
                    color: Colors.red.shade100,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.map_outlined,
                      size: 60,
                      color: AppColors.primaryRed,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.m),
            Row(
              children: const [
                Icon(Icons.location_on, color: AppColors.primaryRed),
                SizedBox(width: AppSpacing.s),
                Expanded(
                  child: Text(
                    address,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.l),
            Container(
              padding: const EdgeInsets.all(AppSpacing.m),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                children: const [
                  _TrackingStep(
                    isDone: true,
                    title: 'Pesanan Diterima',
                    subtitle: 'Restoran sedang menyiapkan pesananmu',
                  ),
                  SizedBox(height: AppSpacing.s),
                  _TrackingStep(
                    isDone: true,
                    title: 'Pesanan Diambil Kurir',
                    subtitle: 'Driver sedang menuju lokasimu',
                  ),
                  SizedBox(height: AppSpacing.s),
                  _TrackingStep(
                    isDone: false,
                    title: 'Pesanan Tiba',
                    subtitle: 'Pesanan akan tiba sesaat lagi',
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.l),
            PrimaryButton(
              label: 'Lihat Status Pesanan',
              onPressed: () => context.push('/order-status'),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrackingStep extends StatelessWidget {
  final bool isDone;
  final String title;
  final String subtitle;

  const _TrackingStep({
    required this.isDone,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDone ? Colors.green : AppColors.textGrey;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
