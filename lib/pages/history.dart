
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';
import '../providers/cart_provider.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  String _selectedFilter = 'Semua';
  static const List<String> _filters = ['Semua', 'Draft', 'Selesai'];

  final DateFormat _dateFormat = DateFormat('dd MMM yyyy', 'id_ID');
  final DateFormat _timeFormat = DateFormat('HH:mm', 'id_ID');

  String _formatDateTime(DateTime dt) {
//    return '${_dateFormat.format(dt)} ▪ ${_timeFormat.format(dt)}';
    return '${_dateFormat.format(dt)}, ${_timeFormat.format(dt)}';
  }

  @override
  Widget build(BuildContext context) {
    final allTransactions = context.watch<CartProvider>().transactions;

    final filteredTransactions = _selectedFilter == 'Semua'
        ? allTransactions
        : allTransactions
            .where((trx) => trx.status == _selectedFilter)
            .toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Riwayat Transaksi',
          style: GoogleFonts.poppins(
              color: AppColors.blueColor,
              fontWeight: FontWeight.w600,                 
              fontSize: 14,               
          ),
        ),

        backgroundColor: Colors.white,
      ),
      
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
            child: Row(
              children: _filters.map((filter) {
                final isSelected = _selectedFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _selectedFilter = filter),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: filteredTransactions.isEmpty
                ? Center(
                    child: Text(
                      _selectedFilter == 'Semua'
                          ? 'Belum ada transaksi tersimpan.'
                          : 'Belum ada transaksi berstatus $_selectedFilter.',
                      style: const TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: filteredTransactions.length,
                    itemBuilder: (context, index) {
                      final trx = filteredTransactions[index];
                      final isDraft = trx.status == 'Draft';
                      return Card(
                        color: Colors.white,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: Icon(
                            isDraft ? Icons.save_as : Icons.check_circle,
                            color: isDraft ? Colors.orange : Colors.green,
                          ),
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${trx.id} • ${trx.status}: ${_formatDateTime(trx.dateTime)}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
//                              const SizedBox(height: 2),
//                              Text(
//                                _formatDateTime(trx.dateTime),
//                                style: const TextStyle(
//                                  fontWeight: FontWeight.bold,
//                                ),
//                              ),
                            ],
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                formatRupiah(trx.total),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xff3629B7),
                                ),
                              ),
                              Text(
                                 isDraft
                                 ? '${trx.items.length} jenis barang • Diskon ${formatRupiah(trx.discount)}'
                                 : '${trx.items.length} jenis barang • Diterima ${formatRupiah(trx.cashReceived)} • Kembali ${formatRupiah(trx.changeAmount)}',
                              ),
//                          trailing: Text(

                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}