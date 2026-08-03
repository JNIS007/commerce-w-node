import 'package:amazonclonewithadmin/common/widgets/bottom_bar.dart';
import 'package:amazonclonewithadmin/constants/global_variables.dart';
import 'package:amazonclonewithadmin/constants/utils.dart';
import 'package:amazonclonewithadmin/features/admin/screens/admin_screen.dart';
import 'package:amazonclonewithadmin/features/auth/screens/auth_screen.dart';
import 'package:amazonclonewithadmin/features/auth/services/auth_service.dart';
import 'package:amazonclonewithadmin/providers/user_provider.dart';
import 'package:amazonclonewithadmin/router.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (context) => UserProvider())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final AuthService authService = AuthService();

  @override
  void initState() {
    // LOGIN BYPASS: disabled while backend auth is unavailable locally.
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   authService.getUserData(context: context);
    // });
    super.initState();
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: rootScaffoldMessengerKey,
      title: 'Amazon Clone',
      theme: ThemeData(
        scaffoldBackgroundColor: GlobalVariables.backgroundColor,
        appBarTheme: AppBarTheme(
          elevation: 0,

          iconTheme: IconThemeData(color: Colors.black),
        ),
        colorScheme: ColorScheme.light(),
        primaryColor: GlobalVariables.secondaryColor,
      ),
      onGenerateRoute: (settings) => generateRoute(settings),
      // LOGIN BYPASS: forced to BottomBar while backend auth is unavailable locally.
      // Original: Provider.of<UserProvider>(context).user.token.isNotEmpty
      //     ? Provider.of<UserProvider>(context).user.type == 'user'
      //           ? const BottomBar()
      //           : AdminScreen()
      //     : const AuthScreen(),
      home: const BottomBar(),
    );
  }
}
