import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/order_history_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/feedback_screen.dart';
import 'providers/cart_provider.dart';
import 'providers/product_provider.dart';
import 'config/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (ctx) => CartProvider(),
        ),
        ChangeNotifierProvider(
          create: (ctx) => ProductProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'Appy Friz - By Amal Private Limited',
        theme: AppTheme.theme,
        initialRoute: '/login',
        routes: {
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/home': (context) => const HomeScreen(),
          '/cart': (context) => const CartScreen(),
          '/checkout': (context) => const CheckoutScreen(),
          '/orders': (context) => OrderHistoryScreen(),
          '/profile': (context) => const Center(child: Text('Profile Screen - Coming Soon')),
          '/forgot-password': (context) => const ForgotPasswordScreen(),
          '/feedback': (context) => const FeedbackScreen(),
        },
        onUnknownRoute: (settings) {
          return MaterialPageRoute(
            builder: (context) => const Center(
              child: Text('Page Not Found'),
            ),
          );
        },
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
