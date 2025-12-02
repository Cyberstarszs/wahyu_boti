import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../shared/models/menu_item.dart';
import '../../menu/application/menu_controller.dart';
import '../../cart/application/cart_controller.dart';

class MenuDetailPage extends ConsumerStatefulWidget {
  final String menuId;

  const MenuDetailPage({super.key, required this.menuId});

  @override
  ConsumerState<MenuDetailPage> createState() => _MenuDetailPageState();
}

class _MenuDetailPageState extends ConsumerState<MenuDetailPage> {
  int quantity = 1;

  String _assetForItem(MenuItem item) {
    final id = item.id.toString();
    if (id == '1') return 'assets/images/p1.png';
    if (id == '2') return 'assets/images/p2.png';
    if (id == '3') return 'assets/images/p3.png';
    return 'assets/images/p1.png';
  }

  String _detailTitle(MenuItem item) {
    final id = item.id.toString();
    if (id == '1') return 'Paket 1 Tok Patok';
    if (id == '2') return 'Paket 2 Tok Patok';
    if (id == '3') return 'Paket 3 Tok Patok';
    return '${item.name} Tok Patok';
  }

  String _isiMenuText(MenuItem item) {
    final id = item.id.toString();
    switch (id) {
      case '1':
        return '• Nasi hangat pulen\n• Ayam geprek bagian paha/dada\n• Air mineral dingin (600 ml)';
      case '2':
        return '• Nasi hangat pulen\n• Ayam goreng bagian sayap/paha\n• Air mineral dingin (600 ml)';
      case '3':
        return '• Nasi hangat pulen\n• Dada ayam krispi\n• Air mineral dingin (600 ml)';
      default:
        return '• Nasi hangat pulen\n• Ayam goreng pilihan\n• Air mineral dingin (600 ml)';
    }
  }

  @override
  Widget build(BuildContext context) {
    final menuState = ref.watch(menuControllerProvider);
    final cartController = ref.read(cartControllerProvider.notifier);

    MenuItem? findItem(List<MenuItem> items) {
      try {
        return items.firstWhere((e) => e.id.toString() == widget.menuId);
      } catch (_) {
        return null;
      }
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
  icon: const Icon(Icons.arrow_back_ios_new, size: 18),
  onPressed: () => context.go('/home'),
),

        title: const Text(
          'Detail',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        actions: const [
          Icon(Icons.favorite_border),
          SizedBox(width: 16),
        ],
      ),
      body: menuState.when(
        data: (items) {
          final item = findItem(items);
          if (item == null) {
            return const Center(child: Text('Menu tidak ditemukan'));
          }
          final imageAsset = _assetForItem(item);
          final isiMenu = _isiMenuText(item);
          final title = _detailTitle(item);
          final totalPrice = item.price * quantity;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.l),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryRed,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          item.name.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Center(
                        child: Image.asset(
                          imageAsset,
                          height: 140,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.l),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Isi Menu:',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isiMenu,
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: AppSpacing.m),
                const Text(
                  'Deskripsi Singkat',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.description,
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: AppSpacing.l),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        _CircleIconButton(
                          icon: Icons.remove,
                          onTap: () {
                            if (quantity > 1) {
                              setState(() => quantity--);
                            }
                          },
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            '$quantity',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        _CircleIconButton(
                          icon: Icons.add,
                          onTap: () => setState(() => quantity++),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          'Harga Total',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textGrey,
                          ),
                        ),
                        Text(
                          'Rp ${totalPrice.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryRed,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.l),
                PrimaryButton(
                  label: 'Tambahkan ke Keranjang',
                  onPressed: () async {
                    await cartController.addItem(item, quantity);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Ditambahkan ke keranjang'),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Gagal memuat detail: $e')),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleIconButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onTap,
      radius: 22,
      child: Container(
        width: 28,
        height: 28,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.cardGrey,
        ),
        child: Icon(
          icon,
          size: 18,
        ),
      ),
    );
  }
}
