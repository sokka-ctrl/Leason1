import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      //работа с темами, appBar, listTile, dividers, texts
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarThemeData(
          backgroundColor: Colors.black26,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          )
        ),
        listTileTheme: ListTileThemeData(
          iconColor: Colors.white
        ),
        dividerTheme: DividerThemeData(
          color: Colors.white38,
          thickness: 1,
          space: 1
        ),
        textTheme: TextTheme(
          labelSmall: const TextStyle(
          color: Colors.white54,
          fontWeight: FontWeight.w400,
          fontSize: 16,
        ),
          bodyMedium: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        scaffoldBackgroundColor: Colors.black54,
      ),
      //
      home: const MyHomePage(title: 'Crypto currencies app'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  void addCrypto(){

  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      //AppBar
      appBar: AppBar(
        title: Text(widget.title),centerTitle: true,
      ),
      //ListView
      body: ListView.separated(
        //Сам Divider
        separatorBuilder: (context, i) => const Divider(),
        itemCount: 20,
        //ItemBuilder для ListView
        itemBuilder: (context, i) => ListTile(
          //Содержание ListTile
          title: Text('Bitcoin', style: theme.textTheme.bodyMedium),
          subtitle: Text(
            '999 dollars',
            style: theme.textTheme.labelSmall
          ),
          //Click
          onTap: addCrypto,
          //SVG на начало
          leading: SvgPicture.asset('assets/svgs/bitcoin.svg', width: 35, height: 35),
          // Иконка на конец
          trailing: Icon(Icons.keyboard_arrow_right, size: 30,),
        ),
      ),
      //Кнопка
      floatingActionButton: FloatingActionButton(
        onPressed: addCrypto, child: Icon(Icons.add_box_outlined, fontWeight: FontWeight.w200,),
      ),
    );
  }
}
