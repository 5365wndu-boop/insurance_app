import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme/app_theme.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: AppTheme.navy,
    statusBarIconBrightness: Brightness.light,
  ));
  runApp(const InsuranceCaseApp());
}

class InsuranceCaseApp extends StatelessWidget {
  const InsuranceCaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '보험사례 탐색기',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: const HomeScreen(),
    );
  }
}
