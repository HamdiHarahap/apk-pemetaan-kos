import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'pages/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://nekwdjrdhkxdyzcrzoud.supabase.co',
    anonKey: 'sb_publishable_ZLrFl2Yyf3gFMAFSK3jMxA_hQJUS_I9',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pemetaan Kos',

      theme: ThemeData(primarySwatch: Colors.brown, useMaterial3: true),

      home: const HomePage(),
    );
  }
}
