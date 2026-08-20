import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/providers/pos_provider.dart';
import 'presentation/screens/pos_home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PosProvider()),
      ],
      child: MaterialApp(
        title: 'POS Master Transaction',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'sans-serif',
        ),
        home: const PosHomeScreen(),
      ),
    );
  }
}
