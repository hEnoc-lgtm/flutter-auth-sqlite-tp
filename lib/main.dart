import 'package:material_ui/material_ui.dart';
import 'screens/register_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EneamAuthApp());
}

class EneamAuthApp extends StatelessWidget {
  const EneamAuthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TP Flutter Auth SQLite',
      localizationsDelegates: const [
        DefaultMaterialLocalizations.delegate,
        DefaultWidgetsLocalizations.delegate,
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF005B66)),
        useMaterial3: true,
      ),
      home: const RegisterPage(),
    );
  }
}