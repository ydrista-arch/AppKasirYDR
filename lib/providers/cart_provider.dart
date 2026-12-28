import 'package:flutter/material.dart';
import '../helpers/database_helper.dart';
import '../models/cart_item.dart';
import '../models/product_model.dart';
import '../models/transaction_model.dart';

class CartProvider extends ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  static const List<HerbalProduct> _seedProducts = [ 
    HerbalProduct(
      id: '1',
      sku: 'SKU-MAD-001',
      name: 'Madu Hutan Murni 500ml',
      category: 'Madu & Cairan',
      price: 85000,
      image: 'https://down-id.img.susercontent.com/file/id-11134207-82251-mgbsk4zdtr7x68?auto=format&fit=crop&w=500&q=80',
      unit: 50,
      stock: 50
    ),
    HerbalProduct(
      id: '2',
      sku: 'SKU-JAH-002',
      name: 'Ekstrak Jahe Merah Hangat',
      category: 'Kapsul & Ekstrak',
      price: 35000,
      image: 'https://down-id.img.susercontent.com/file/87fd9b32f8a96787748118e250fcd75e?auto=format&fit=crop&w=500&q=80',
      unit: 40,
      stock: 40
    ),
    HerbalProduct(
      id: '3',
      sku: 'SKU-TMW-003',
      name: 'Kapsul Temulawak Organik',
      category: 'Kapsul & Ekstrak',
      price: 55000,
      image: 'https://images.alodokter.com/dk0z4ums3/image/upload/c_scale,h_750,w_750/v1/production/pharmacy/products/1777434935_sari_temu?auto=format&fit=crop&w=500&q=80',
      unit: 35,
      stock: 35      
    ),
    HerbalProduct(
      id: '4',
      sku: 'SKU-ZTN-004',
      name: 'Minyak Zaitun Extra Virgin',
      category: 'Teh & Minyak',
      price: 68000,
      image: 'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?auto=format&fit=crop&w=500&q=80',
      unit: 30,
      stock: 30      
    ),
    HerbalProduct(
      id: '5',
      sku: 'SKU-TEH-005',
      name: 'Teh Hijau Daun Celup',
      category: 'Teh & Minyak',
      price: 28000,
      image: 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?auto=format&fit=crop&w=500&q=80',
      unit: 60,
      stock: 60      
    ),
    HerbalProduct(
      id: '6',
      sku: 'SKU-HBS-006',
      name: 'Habbatussauda Oil 60 Kapsul',
      category: 'Kapsul & Ekstrak',
      price: 75000,
      image: 'https://down-id.img.susercontent.com/file/id-11134207-7r98w-llth3yzt7oo150@resize_w450_nl.webp?auto=format&fit=crop&w=500&q=80',
      unit: 25,
      stock: 25      
    ),
    HerbalProduct(
      id: '7',
      sku: 'SKU-KNY-007',
      name: 'Kunyit Asam Cair Alami',
      category: 'Madu & Cairan',
      price: 24000,
      image: 'https://sidomunculstore.com/cdn/shop/articles/thumbnail_264.jpg?auto=format&fit=crop&w=500&q=80',
      unit: 45,
      stock: 45
    ),
    HerbalProduct(
      id: '8',
      sku: 'SKU-KLR-008',
      name: 'Ekstrak Daun Kelor Kapsul',
      category: 'Kapsul & Ekstrak',
      price: 49000,
      image: 'https://d3bbrrd0qs69m4.cloudfront.net/images/product/large/apotek_online_k24klik_202612221054211152122_K-LOR-EKSTRAK-DAUN-KELOR--1-botol-isi-60-kapsul-.png?auto=format&fit=crop&w=500&q=80',
      unit: 32,
      stock: 32
    ),
    HerbalProduct(
      id: '9',
      sku: 'SKU-PRP-009',
      name: 'Propolis Trigona Tetes 15ml',
      category: 'Madu & Cairan',
      price: 95000,
      image: 'https://down-id.img.susercontent.com/file/id-11134207-7rbk6-m9tke5bchp9vee_tn?auto=format&fit=crop&w=500&q=80',
      unit: 20,
      stock: 20
    ),
    HerbalProduct(
      id: '10',
      sku: 'SKU-SRO-010',
      name: 'Teh Rosella Kering Seduh',
      category: 'Teh & Minyak',
      price: 32000,
      image: 'https://images.unsplash.com/photo-1597318181409-cf64d0b5d8a2?auto=format&fit=crop&w=500&q=80',
      unit: 50,
      stock: 50
    ),
    HerbalProduct(
      id: '11',
      sku: 'SKU-KMC-011',
      name: 'Kapsul Kumis Kucing Herbal',
      category: 'Kapsul & Ekstrak',
      price: 46000,
      image: 'https://down-id.img.susercontent.com/file/id-11134207-7rasf-m2bw3fyxnkgz33_tn?auto=format&fit=crop&w=500&q=80',
      unit: 28,
      stock: 28
    ),
    HerbalProduct(
      id: '12',
      sku: 'SKU-MNY-012',
      name: 'Minyak Kayu Putih Asli 120ml',
      category: 'Teh & Minyak',
      price: 38000,
      image: 'https://images.unsplash.com/photo-1608571423902-eed4a5ad8108?auto=format&fit=crop&w=500&q=80',
      unit: 40,
      stock: 40
    ),
    HerbalProduct(
      id: '13',
      sku: 'SKU-SMN-013',
      name: 'Sari Mengkudu Murni 500ml',
      category: 'Madu & Cairan',
      price: 62000,
      image: 'https://down-id.img.susercontent.com/file/sg-11134201-7qvg1-liiz0jk9iqz12f@resize_w450_nl.webp?auto=format&fit=crop&w=500&q=80',
      unit: 22,
      stock: 22
    ),
    HerbalProduct(
      id: '14',
      sku: 'SKU-BWP-014',
      name: 'Bawang Putih Tunggal Kapsul',
      category: 'Kapsul & Ekstrak',
      price: 52000,
      image: 'https://img.lazcdn.com/g/p/6c4fa2ca08f8d1bc88b92120e4791fe3.jpg_720x720q80.jpg_.webp?auto=format&fit=crop&w=500&q=80',
      unit: 35,
      stock: 35
    ),
    HerbalProduct(
      id: '15',
      sku: 'SKU-THJ-015',
      name: 'Teh Jati Cina Daun Herbal',
      category: 'Teh & Minyak',
      price: 27000,
      image: 'https://www.static-src.com/wcsstore/Indraprastha/images/catalog/full/catalog-image/103/MTA-185188350/no_brand_full01_izgrvhas.webp?auto=format&fit=crop&w=500&q=80',
      unit: 55,
      stock: 55
    ),
    HerbalProduct(
      id: '16',
      sku: 'SKU-MDF-016',
      name: 'Madu Klanceng Murni 250ml',
      category: 'Madu & Cairan',
      price: 78000,
      image: 'https://down-id.img.susercontent.com/file/id-11134207-7rasa-m1a020c0glut29_tn?auto=format&fit=crop&w=500&q=80',
      unit: 18,
      stock: 18
    ),
    HerbalProduct(
      id: '17',
      sku: 'SKU-SML-017',
      name: 'Ekstrak Sambiloto Kapsul',
      category: 'Kapsul & Ekstrak',
      price: 44000,
      image: 'https://img.lazcdn.com/g/p/3b19bf85f8fc13955667301a4201bc70.jpg_720x720q80.jpg_.webp?auto=format&fit=crop&w=500&q=80',
      unit: 30,
      stock: 30
    ),
    HerbalProduct(
      id: '18',
      sku: 'SKU-MJK-018',
      name: 'Minyak Kemiri Rambut Alami',
      category: 'Teh & Minyak',
      price: 41000,
      image: 'https://images.alodokter.com/dk0z4ums3/image/upload/v1784615865/attached_image/minyak-kemiri-terbaik-untuk-rambut-sehat-dan-lebat-4-alodokter.jpg?auto=format&fit=crop&w=500&q=80',
      unit: 26,
      stock: 26
    ),
    HerbalProduct(
      id: '19',
      sku: 'SKU-SRK-019',
      name: 'Sirup Kencur Hangat Herbal',
      category: 'Madu & Cairan',
      price: 29000,
      image: 'https://down-id.img.susercontent.com/file/id-11134207-81ztn-mf4vbptc28lq81@resize_w450_nl.webp?auto=format&fit=crop&w=500&q=80',
      unit: 42,
      stock: 42
    ),
    HerbalProduct(
      id: '20',
      sku: 'SKU-PGN-020',
      name: 'Kapsul Pegagan Daya Ingat',
      category: 'Kapsul & Ekstrak',
      price: 58000,
      image: 'https://www.static-src.com/wcsstore/Indraprastha/images/catalog/full/catalog-image/101/MTA-180983125/brd-44261_herbal-indo-utama-pegagan-meningkatkan-daya-ingat-dan-sirkulasi-darah_full01-4ecbcc8d.jpg?auto=format&fit=crop&w=500&q=80',
      unit: 24,
      stock: 24
    ),
  ];

  List<HerbalProduct> _products = List.of(_seedProducts);
  final Map<String, CartItem> _items = {};
  final List<TransactionRecord> _transactions = [];

  bool _discountIsPercent = false;
  double _discountInput = 0;
  static const double _taxRate = 0.11;

  //** Getter untuk membaca data dari luar */
  List<HerbalProduct> get products => List.unmodifiable(_products);
  List<CartItem> get cartItems => _items.values.toList();
  List<TransactionRecord> get transactions => List.unmodifiable(_transactions);

  bool get discountIsPercent => _discountIsPercent;
  double get discountInput => _discountInput;

  int get totalItemCount =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  //** Getter untuk menghitung total harga dari item di dalam keranjang */
  int get totalPrice =>
      _items.values.fold(0, (sum, item) => sum + item.subtotal);

  int get discountAmount {
    if (totalPrice == 0 || _discountInput <= 0) return 0;
    final raw = _discountIsPercent
        ? (totalPrice * (_discountInput.clamp(0, 100) / 100)).round()
        : _discountInput.round();
    return raw > totalPrice ? totalPrice : raw;
  }

  int get taxAmount {
    final taxable = (totalPrice - discountAmount).clamp(0, totalPrice);
    return (taxable * _taxRate).round();
  }

  int get totalAmount {
    final taxable = (totalPrice - discountAmount).clamp(0, totalPrice);
    return (taxable + taxAmount).clamp(0, 999999999);
  }

  int getQuantity(String productId) => _items[productId]?.quantity ?? 0;

  Future<void> initFromDatabase() async {
    await _dbHelper.seedDefaultProducts(
      _seedProducts.map(ProductModel.fromHerbalProduct).toList(),
    );
    final dbProducts = await _dbHelper.getProducts();
    if (dbProducts.isNotEmpty) {
      _products = dbProducts.map((e) => e.toHerbalProduct()).toList();
    }
    final dbTransactions = await _dbHelper.getTransactions();
    _transactions
      ..clear()
      ..addAll(dbTransactions.map((e) => e.toRecord()));
    notifyListeners();
  }

  //** Logika Tambah Produk ke Keranjang */
  void addToCart(HerbalProduct product) {
    if (product.stock <= 0) return;
    if (_items.containsKey(product.id)) {
      if (_items[product.id]!.quantity < product.stock) {
        _items[product.id]!.quantity += 1;
      }
    } else {
      _items[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners(); //** Kirim sinyal pengumuman ke seluruh UI */
  }

  void incrementQuantity(String id) {
    final item = _items[id];
    if (item == null) return;
    if (item.quantity < item.product.stock) {
      item.quantity += 1;
      notifyListeners(); //** Memicu UI Refresh secara otomatis */
    }
  }

  //** Logika Kurangi Kuantitas Item di Keranjang */
  void decrementQuantity(String id) {
    final item = _items[id];
    if (item == null) return;
    if (item.quantity > 1) {
      item.quantity -= 1;
    } else {
      //** Auto-remove item ketika kuantitas mencapai 0 */
      _items.remove(id);
    }
    if (_items.isEmpty) {
      _discountInput = 0;
      _discountIsPercent = false;
    }
    notifyListeners();
  }

  //** Logika Hapus Item dari Keranjang */
  void removeItem(String id) {
    _items.remove(id);
    if (_items.isEmpty) {
      _discountInput = 0;
      _discountIsPercent = false;
    }
    notifyListeners();
  }

  void updateNote(String id, String note) {
    final item = _items[id];
    if (item != null) {
      item.note = note.trim();
      notifyListeners();
    }
  }

  void setDiscount({required bool isPercent, required double value}) {
    _discountIsPercent = isPercent;
    _discountInput = value < 0 ? 0 : value;
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    _discountInput = 0;
    _discountIsPercent = false;
    notifyListeners();
  }

  Future<void> saveTransaction(
    String status, {
    int cashReceived = 0,
    int changeAmount = 0,
  } )  async {  
    if (_items.isEmpty) return;

    final itemsCopy = _items.values
        .map(
          (e) => CartItem(
            product: e.product,
            quantity: e.quantity,
            note: e.note,
          ),
        )
        .toList();

    final int finalTotal = totalAmount;
    final int safeCashReceived = status == 'Selesai'
        ? (cashReceived < finalTotal ? finalTotal : cashReceived)
        : 0;
    final int safeChangeAmount = status == 'Selesai'
        ? (changeAmount > 0
            ? changeAmount
            : (safeCashReceived - finalTotal).clamp(0, 999999999))
        : 0;

    final record = TransactionRecord(
      id: 'TRX-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      dateTime: DateTime.now(),
      items: itemsCopy,
      subtotal: totalPrice,
      tax: taxAmount,
      discount: discountAmount,
      total: finalTotal,
      cashReceived: safeCashReceived,
      changeAmount: safeChangeAmount,
      status: status,
    );

  if (status == 'Selesai') {
      //* Update Stock */
      for (final item in itemsCopy) {
        final idx = _products.indexWhere((p) => p.id == item.product.id);
        if (idx != -1) {
          final updatedStock =
              (_products[idx].stock - item.quantity).clamp(0, _products[idx].unit);
          _products[idx] = _products[idx].copyWith(stock: updatedStock);
          await _dbHelper.updateProductStock(item.product.id, updatedStock);
        }
      }
    }

    await _dbHelper.insertTransaction(TransactionModel.fromRecord(record));
    _transactions.insert(0, record);
    clearCart();
  }
}

String formatRupiah(int amount, {bool withCommaDash = false}) {
  final str = amount.abs().toString();
  final buffer = StringBuffer();
  for (int i = 0; i < str.length; i++) {
    if (i > 0 && (str.length - i) % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(str[i]);
  }
  final sign = amount < 0 ? '-' : '';
  final suffix = withCommaDash ? ',-' : '';
  return '$sign${'Rp. '}${buffer.toString()}$suffix';
}