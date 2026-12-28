//** Model untuk produk herbal */
class HerbalProduct {
  final String id;
  final String sku;
  final String name;
  final String category;
  final int price;
  final String image;
  final int unit;  //** Stok awal */
  final int stock; //** Stok akhir setelah transaksi */

  const HerbalProduct({
    required this.id,
    required this.sku,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    this.unit = 0,
    this.stock = 0,
  });

HerbalProduct copyWith({
    String? id,
    String? sku,
    String? name,
    String? category,
    int? price,
    String? image,
    int? unit,
    int? stock,
  }) {
    return HerbalProduct(
      id: id ?? this.id,
      sku: sku ?? this.sku,
      name: name ?? this.name,
      category: category ?? this.category,
      price: price ?? this.price,
      image: image ?? this.image,
      unit: unit ?? this.unit,
      stock: stock ?? this.stock,
    );
  }
}

class CartItem {
  final HerbalProduct product;
  int quantity;
  String note;

  CartItem({
    required this.product,
    this.quantity = 1, //** Default kuantitas awal adalah 1 */
    this.note = '',
  });

  int get subtotal => product.price * quantity;
}

class TransactionRecord {
  final String id;
  final DateTime dateTime;
  final List<CartItem> items;
  final int subtotal;
  final int tax;
  final int discount;
  final int total;
  final int cashReceived; //** Uang diterima kasir            */
  final int changeAmount; //** Uang kembalian untuk pembeli   */
  final String status; //** 'Selesai' atau 'Draft'            */

  const TransactionRecord({
    required this.id,
    required this.dateTime,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.discount,
    required this.total,
    this.cashReceived = 0,
    this.changeAmount = 0,
    required this.status,
  });
}