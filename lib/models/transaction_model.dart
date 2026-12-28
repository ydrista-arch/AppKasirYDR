//** ------------------------------------------------------------------------- */
//** Sesi 9 - Instruksi 3:                                                     */
//** Buat class Model `TransactionModel` (`lib/models/transaction_model.dart`) */
//** lengkap dengan method `toMap()` dan `fromMap()`.                          */
//** ------------------------------------------------------------------------- */

import 'dart:convert';
import 'cart_item.dart';

class TransactionModel {
  final String id;
  final String dateTime; //** ISO-8601 string */
  final String itemsJson;
  final int itemCount;
  final int subtotal;
  final int tax;
  final int discount;
  final int total;
  final int cashReceived;
  final int changeAmount;
  final String status; //** 'Selesai' atau 'Draft' */

  const TransactionModel({
    required this.id,
    required this.dateTime,
    required this.itemsJson,
    required this.itemCount,
    required this.subtotal,
    required this.tax,
    required this.discount,
    required this.total,
    required this.cashReceived,
    required this.changeAmount,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date_time': dateTime,
      'items_json': itemsJson,
      'item_count': itemCount,
      'subtotal': subtotal,
      'tax': tax,
      'discount': discount,
      'total': total,
      'cash_received': cashReceived,
      'change_amount': changeAmount,
      'status': status,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'] as String,
      dateTime: map['date_time'] as String,
      itemsJson: (map['items_json'] as String?) ?? '[]',
      itemCount: (map['item_count'] as int?) ?? 0,
      subtotal: (map['subtotal'] as int?) ?? 0,
      tax: (map['tax'] as int?) ?? 0,
      discount: (map['discount'] as int?) ?? 0,
      total: (map['total'] as int?) ?? 0,
      cashReceived: (map['cash_received'] as int?) ?? 0,
      changeAmount: (map['change_amount'] as int?) ?? 0,
      status: (map['status'] as String?) ?? 'Selesai',
    );
  }

  factory TransactionModel.fromRecord(TransactionRecord record) {
    final encodedItems = jsonEncode(
      record.items
          .map(
            (e) => {
              'product_id': e.product.id,
              'sku': e.product.sku,
              'name': e.product.name,
              'price': e.product.price,
              'quantity': e.quantity,
              'note': e.note,
            },
          )
          .toList(),
    );

    return TransactionModel(
      id: record.id,
      dateTime: record.dateTime.toIso8601String(),
      itemsJson: encodedItems,
      itemCount: record.items.fold(0, (sum, e) => sum + e.quantity),
      subtotal: record.subtotal,
      tax: record.tax,
      discount: record.discount,
      total: record.total,
      cashReceived: record.cashReceived,
      changeAmount: record.changeAmount,
      status: record.status,
    );
  }

  TransactionRecord toRecord() {
    final List<dynamic> decoded =
        itemsJson.isNotEmpty ? (jsonDecode(itemsJson) as List<dynamic>) : [];

    final parsedItems = decoded.map((raw) {
      final map = raw as Map<String, dynamic>;
      return CartItem(
        product: HerbalProduct(
          id: (map['product_id'] as String?) ?? '',
          sku: (map['sku'] as String?) ?? '',
          name: (map['name'] as String?) ?? '',
          category: '',
          price: (map['price'] as int?) ?? 0,
          image: '',
        ),
        quantity: (map['quantity'] as int?) ?? 1,
        note: (map['note'] as String?) ?? '',
      );
    }).toList();

    return TransactionRecord(
      id: id,
      dateTime: DateTime.tryParse(dateTime) ?? DateTime.now(),
      items: parsedItems,
      subtotal: subtotal,
      tax: tax,
      discount: discount,
      total: total,
      cashReceived: cashReceived,
      changeAmount: changeAmount,
      status: status,
    );
  }
}