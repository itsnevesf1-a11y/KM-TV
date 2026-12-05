import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const KmTvApp());
}

class KmTvApp extends StatelessWidget {
  const KmTvApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KM TV',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black),
      home: const KmTvScreen(),
    );
  }
}

class KmTvScreen extends StatefulWidget {
  const KmTvScreen({super.key});

  @override
  State<KmTvScreen> createState() => _KmTvScreenState();
}

class _KmTvScreenState extends State<KmTvScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black)
      ..loadFlutterAsset('web/index.html');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(child: WebViewWidget(controller: _controller)),
    );
  }
}
