import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import 'pages/colors.dart';
import 'pages/login.dart';
import 'providers/cart_provider.dart';

//** ------------------------------------------------------------------------------------------------ */
//** Sesi-9 Instruksi 2                                                                               */
//** Tambahkan inisialisasi `databaseFactoryFfiWeb` di `main.dart` menggunakan kondisi `if (kIsWeb)`. */
//** ------------------------------------------------------------------------------------------------ */
  
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }

  await initializeDateFormatting('id_ID');

  final cartProvider = CartProvider();
  await cartProvider.initFromDatabase();

  runApp(
    ChangeNotifierProvider<CartProvider>.value(
      value: cartProvider,
      child: const AppKasirYDR(),
    ),
  );
}

class AppKasirYDR extends StatelessWidget {
  const AppKasirYDR({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AppKasir Yosef Darma Rista - ARN181-22191',
      theme: ThemeData(
        useMaterial3: true, 
        colorSchemeSeed: AppColors.tealColor,     
        scaffoldBackgroundColor: AppColors.whiteColor,
        appBarTheme: AppBarTheme(backgroundColor: AppColors.whiteColor),
        inputDecorationTheme: InputDecorationThemeData(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0)),
          ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.blueColor,
            foregroundColor: AppColors.whiteColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            padding: EdgeInsets.all(20),
          ),
        ),

        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            padding: EdgeInsets.all(20),
          ),
        ),
      ),
      home: const LoginPage(),        
    );
  }
}
