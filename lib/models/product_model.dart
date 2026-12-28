//** ------------------------------------------------------------------------ */
//** Sesi 9 - Instruksi 3:                                                    */
//** Buat class Model `Product` (`lib/models/product_model.dart`)             */
//** lengkap dengan method `toMap()` dan `fromMap()`.                         */
//** ------------------------------------------------------------------------ */

import 'cart_item.dart';

class ProductModel {
  final String id;
  final String sku;
  final String name;
  final String category;
  final int price;
  final String image;
  final int unit;  // Stok awal
  final int stock; // Stok akhir setelah transaksi

  const ProductModel({
    required this.id,
    required this.sku,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    required this.unit,
    required this.stock,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'sku': sku,
      'name': name,
      'category': category,
      'price': price,
      'image': image,
      'unit': unit,
      'stock': stock,
    };
  }

  factory ProductModel.fromMap(Map<String, dynamic> map) {
    final unitVal = (map['unit'] as int?) ?? 0;
    return ProductModel(
      id: map['id'] as String,
      sku: map['sku'] as String,
      name: map['name'] as String,
      category: map['category'] as String,
      price: (map['price'] as int?) ?? 0,
      image: (map['image'] as String?) ?? '',
      unit: unitVal,
      stock: (map['stock'] as int?) ?? unitVal,
    );
  }

  HerbalProduct toHerbalProduct() {
    return HerbalProduct(
      id: id,
      sku: sku,
      name: name,
      category: category,
      price: price,
      image: image,
      unit: unit,
      stock: stock,
    );
  }

  factory ProductModel.fromHerbalProduct(HerbalProduct product) {
    return ProductModel(
      id: product.id,
      sku: product.sku,
      name: product.name,
      category: product.category,
      price: product.price,
      image: product.image,
      unit: product.unit,
      stock: product.stock,
    );
  }
}