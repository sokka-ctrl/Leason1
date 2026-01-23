import 'package:flutter/material.dart';

class Detailcoinscreen extends StatefulWidget {
  const Detailcoinscreen({super.key});

  @override
  State<Detailcoinscreen> createState() => _DetailcoinscreenState();
}


class _DetailcoinscreenState extends State<Detailcoinscreen> {
  String? coinName;
  @override
  void didChangeDependencies() {
    //Принятие аргумента с другого экрана
    final args = ModalRoute.of(context)?.settings.arguments;
      coinName = args as String;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(coinName ?? '...'),
          centerTitle: true
      ),
    );
  }
}
