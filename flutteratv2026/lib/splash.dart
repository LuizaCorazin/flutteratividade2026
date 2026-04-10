import 'package:flutter/material.dart';
import 'home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  String nome = '';
  String idade = '';

  double posicaoY = -200;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _animation = Tween<double>(begin: -200, end: 0).animate(_controller)
      ..addListener(() {
        setState(() {
          posicaoY = _animation.value;
        });
      });

    _controller.forward();
  }

  void irParaHome() {
    if (nome.isEmpty || idade.isEmpty) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => Home(nome: nome, idade: idade),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 255, 234, 97),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Transform.translate(
                offset: Offset(0, posicaoY),
                child: Image.asset('assets/logo.png', width: 200),
              ),

              const SizedBox(height: 40),

              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  decoration: const InputDecoration(
                    labelText: "Digite seu nome",
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) => nome = value,
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Digite sua idade",
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) => idade = value,
                ),
              ),

              ElevatedButton(
                onPressed: irParaHome,
                child: const Text("Entrar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
