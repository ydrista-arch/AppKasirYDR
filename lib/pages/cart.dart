import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'colors.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/cart_item.dart';
import '../providers/cart_provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  static const Color _brandColor = Color(0xff3629B7);
  static const Color _productNameColor = Color(0xFF111827);

  Future<void> _showNoteDialog(BuildContext context, CartItem item) async {
    final controller = TextEditingController(text: item.note);

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('Catatan Khusus - ${item.product.name}'),
          content: TextField(
            controller: controller,
            maxLines: 2,
            decoration: const InputDecoration(
              hintText: 'Contoh: Bungkus bubble wrap tambahan',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () {
                context
                    .read<CartProvider>()
                    .updateNote(item.product.id, controller.text);
                Navigator.pop(dialogContext);
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showDiscountDialog(
    BuildContext context,
    CartProvider provider,
  ) async {
    bool isPercent = provider.discountIsPercent;
    final controller = TextEditingController(
      text: provider.discountInput > 0
          ? provider.discountInput.toStringAsFixed(0)
          : '',
    );

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Tentukan Nilai Diskon'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment<bool>(
                        value: false,
                        label: Text('Nominal (Rp)'),
                      ),
                      ButtonSegment<bool>(
                        value: true,
                        label: Text('Persen (%)'),
                      ),
                    ],
                    selected: {isPercent},
                    onSelectionChanged: (selection) {
                      setDialogState(() => isPercent = selection.first);
                    },
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: controller,
                    keyboardType: TextInputType.number,
                    autofocus: true,
                    decoration: InputDecoration(
                      labelText: isPercent
                          ? 'Persentase Diskon (0 - 100%)'
                          : 'Nominal Diskon (Rp)',
                      labelStyle: const TextStyle(fontSize: 12),    
                      prefixText: isPercent ? null : 'Rp. ',
                      suffixText: isPercent ? '%' : null,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Batal'),
                ),
                FilledButton(
                  onPressed: () {
                    final parsed =
                        double.tryParse(controller.text.replaceAll(',', '.')) ??
                            0;
                    provider.setDiscount(
                      isPercent: isPercent,
                      value: isPercent ? parsed.clamp(0, 100).toDouble() : parsed,
                    );
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Terapkan'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _showCheckoutDialog(
    BuildContext context,
    CartProvider provider,
  ) async {
    final totalBayar = provider.totalAmount;
    final uangController = TextEditingController(text: totalBayar.toString());

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final uangDiterima = int.tryParse(
                  uangController.text.replaceAll(RegExp(r'[^0-9]'), ''),
                ) ??
                0;
            final selisih = uangDiterima - totalBayar;
            final kembalian = selisih >= 0 ? selisih : 0;
            final kurangBayar = selisih < 0 ? selisih.abs() : 0;

            return AlertDialog(
              title: const Text('Total Bayar'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Jumlah yang harus dibayar:'),
                  const SizedBox(height: 4),
                  Text(
                    formatRupiah(totalBayar, withCommaDash: true),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: _brandColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: uangController,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setDialogState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Uang Diterima',
                      prefixText: 'Rp. ',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Kembalian:',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Text(
                        formatRupiah(kembalian, withCommaDash: true),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  if (kurangBayar > 0) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Kurang bayar: ${formatRupiah(kurangBayar)}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Kembali'),
                ),
                FilledButton(
                  onPressed: uangDiterima >= totalBayar
                      ? () {
                          provider.saveTransaction('Selesai');
                          Navigator.pop(dialogContext);
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Transaksi selesai • Kembalian: ${formatRupiah(kembalian)}',
                              ),
                            ),
                          );
                        }
                      : null,
                  child: const Text('Lanjutkan'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(8));

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Daftar Pesanan',
          style: GoogleFonts.poppins(
              color: AppColors.blueColor,
              fontWeight: FontWeight.w600,                 
              fontSize: 14,               
          ),
        ),        
        backgroundColor: Colors.white,
      ),

      //** ----------------------------------------------------------------------------------------------- */
      //** Sesi 8 - Instruksi 4                                                                            */
      //** Terapkan widget Consumer pada halaman keranjang belanja (pages/cart.dart) untuk menampilkan     */
      //** tombol kontrol kuantitas (+ / -) dan teks total harga tagihan secara real-time.                 */
      //** ----------------------------------------------------------------------------------------------- */

      //** Consumer untuk memantau perubahan pada CartProvider */
      body: Consumer<CartProvider>(
        builder: (context, provider, _) {
          final items = provider.cartItems;

          if (items.isEmpty) {
            return const Center(
              child: Text(
                'Keranjang belanja masih kosong.',
                style: TextStyle(color: Colors.grey, fontSize: 15),
              ),
            );
          }
          return Column(
            children: [
              //** Daftar Barang (ListView) */
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return Card(
                      color: Colors.white,
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    item.product.image,
                                    width: 60,
                                    height: 60,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, _, _) => Container(
                                      width: 60,
                                      height: 60,
                                      color:_brandColor.withValues(alpha: 0.08),
                                      child:  const Icon(
                                        Icons.medication,
                                        color:_brandColor,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.product.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14.5,
                                          color: _productNameColor,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        'SKU: ${item.product.sku} • ${formatRupiah(item.product.price)}',
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 12.5,
                                        ),
                                      ),
                                      if (item.note.isNotEmpty) ...[
                                        const SizedBox(height: 4),
                                        Text(
                                          'Catatan: ${item.note}',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontStyle: FontStyle.italic,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.red,
                                  ),
                                  onPressed: () =>
                                      provider.removeItem(item.product.id),
                                ),
                              ],
                            ),
                            const Divider(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextButton.icon(
                                  onPressed: () => _showNoteDialog(context, item),
                                  icon:  Icon(Icons.edit_note, size: 18,
                                    color: AppColors.blueColor,
                                  ),
                                  label: Text(
                                    item.note.isEmpty
                                        ? 'Catatan Khusus'
                                        : 'Ubah Catatan',
                                    style: TextStyle(
                                      color: AppColors.blueColor,
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [

                                    //** Tombol Kontrol Kurangi (-) Kuantitas */
                                    SizedBox(
                                      width: 34,
                                      height: 34,
                                      child: OutlinedButton(
                                        onPressed: () => provider
                                            .decrementQuantity(item.product.id), //** Kurangi/Hapus */
                                        style: OutlinedButton.styleFrom(
                                          padding: EdgeInsets.zero,
                                          backgroundColor: Colors.white,
                                          foregroundColor: _brandColor,
                                          side: const BorderSide(
                                            color: _brandColor,
                                            width: 1.2,
                                          ),
                                          shape: shape,
                                        ),
                                        child: const Icon(
                                          Icons.remove,
                                          size: 17,
                                          color: _brandColor,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 6),

                                    //** Kotak kuantitas di tengah */
                                    Container(
                                      width: 34,
                                      height: 34,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color:
                                            _brandColor.withValues(alpha: 0.08),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        '${item.quantity}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14,
                                          color: _productNameColor,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 6),

                                    //** Tombol Kontrol Tambah (+) Kuantitas */
                                    SizedBox(
                                      width: 34,
                                      height: 34,
                                      child: ElevatedButton(
                                        onPressed: () => provider
                                            .incrementQuantity(item.product.id), //** Tambah Kuantitas */
                                        style: ElevatedButton.styleFrom(
                                          padding: EdgeInsets.zero,
                                          elevation: 0,
                                          backgroundColor: _brandColor,
                                          foregroundColor: Colors.white,
                                          side: const BorderSide(
                                            color: _brandColor,
                                            width: 1.2,
                                          ),
                                          shape: shape,
                                        ),
                                        child: const Icon(
                                          Icons.add,
                                          size: 17,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              //** Detail Transaksi & Tombol Aksi Bawah */
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                  border: Border.all(color: const Color(0xFFD0D5DD)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _RowSummary(
                      label: 'Jumlah Pesanan',
                      value: '${provider.totalItemCount} item',
                    ),
                    const SizedBox(height: 6),
                    _RowSummary(
                      label: 'Subtotal',
                      value: formatRupiah(provider.totalPrice),
                    ),
                    const SizedBox(height: 6),
                    _RowSummary(
                      label: 'Pajak (PPN 11%)',
                      value: formatRupiah(provider.taxAmount),
                    ),
                    const SizedBox(height: 6),
                    InkWell(
                      onTap: () => _showDiscountDialog(context, provider),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Row(
                              children: [
                                Text(
                                  'Diskon',
                                  style: TextStyle(
                                    color: _brandColor,
                                    fontWeight: FontWeight.w600,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Icon(Icons.edit, size: 14, color: _brandColor),
                              ],
                            ),
                            Text(
                              '- ${formatRupiah(provider.discountAmount)}',
                              style: const TextStyle(
                                color: _brandColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Divider(height: 16),
                    //** Ringkasan Estimasi Tagihan Real-Time */
                    _RowSummary(
                      label: 'Estimasi Tagihan',
                      value: formatRupiah(
                        provider.totalAmount,
                        withCommaDash: true,
                      ),
                      isBold: true,
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [

                        //** Tombol Draft */
                        Expanded(
                          child: SizedBox(
                            height: 44,
                            child: OutlinedButton(
                              onPressed: () {
                                provider.saveTransaction('Draft');
                                Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Pesanan disimpan ke Draft'),
                                  ),
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: _brandColor,
                                side: const BorderSide(
                                  color: _brandColor,
                                  width: 1.2,
                                ),
                                shape: shape,
                              ),
                              child: const Text(
                                'Draft',
                                style: TextStyle(
                                  color: _brandColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),

                        //** Tombol Hapus */
                        Expanded(
                          child: SizedBox(
                            height: 44,
                            child: OutlinedButton(
                              onPressed: () => provider.clearCart(),
                              style: ButtonStyle(
                                foregroundColor:
                                    WidgetStateProperty.all(Colors.red),
                                backgroundColor:
                                    WidgetStateProperty.resolveWith((states) {
                                  if (states.contains(WidgetState.hovered)) {
                                    return const Color(0xFFFFEBEE); // red.shade50
                                  }
                                  return Colors.white;
                                }),
                                side: WidgetStateProperty.all(
                                  const BorderSide(
                                    color: _brandColor,
                                    width: 1.2,
                                  ),
                                ),
                                shape: WidgetStateProperty.all(shape),
                              ),
                              child: const Text(
                                'Hapus',
                                style: TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),

                        //** Tombol Lanjutkan */
                        Expanded(
                          flex: 2,
                          child: SizedBox(
                            height: 44,
                            child: ElevatedButton(
                              onPressed: () =>
                                  _showCheckoutDialog(context, provider),
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: _brandColor,
                                foregroundColor: Colors.white,
                                side: const BorderSide(
                                  color: _brandColor,
                                  width: 1.2,
                                ),
                                shape: shape,
                              ),
                              child: const Text(
                                'Lanjutkan',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _RowSummary extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _RowSummary({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: isBold ? 16 : 14,
      fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
      color: isBold ? CartPage._brandColor : Colors.black87,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(value, style: style),
      ],
    );
  }
}