import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'providers/booking_provider.dart';
import 'screens/main_navigation_screen.dart';
import 'screens/splash_screen.dart';
import 'utils/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting('id_ID', null);

  runApp(
    const TeppanGoApp(),
  );
}

class TeppanGoApp extends StatelessWidget {
  const TeppanGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BookingProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'TeppanGo',
        theme: AppTheme.light,
        home: const SplashScreen(nextScreen: MainNavigationScreen()),
      ),
    );
  }
}
