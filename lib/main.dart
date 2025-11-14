import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/farmer_screen.dart';
import 'screens/consumer_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/theme_switcher.dart';
import 'models/product_list.dart';
import 'models/cart_list.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'screens/home.dart';


void main() async {
  await Supabase.initialize(
    url: 'https://tlkvrkfcpxsmlprnuziy.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InRsa3Zya2ZjcHhzbWxwcm51eml5Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDQxNzc4NzUsImV4cCI6MjA1OTc1Mzg3NX0.-WLMc5mQx69zSb4D33rQM5rV6cxmYpFw4gde8ANkQy0'
  );
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => ProductList()),
        ChangeNotifierProvider(create: (_) => CartList()),
      ],
      child: const CropMarketplaceApp(),
    ),
  );
  final supabase = Supabase.instance.client;
}

class CropMarketplaceApp extends StatelessWidget {
  const CropMarketplaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      title: 'Farm Direct',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,
      debugShowCheckedModeBanner: false,
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const ConsumerScreen(),
    const FarmerScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farm Direct'),
        actions: const [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: null,
          ),
          ThemeSwitcher(),
        ],

      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_basket),
            label: 'Buy',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.agriculture),
            label: 'Sell',
          ),
        ],
      ),
    );
  }
}



