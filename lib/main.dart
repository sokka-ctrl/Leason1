import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:newapp/DetailCoinScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Leason1',
      //работа с темами, appBar, listTile, dividers, texts
      theme: ThemeData(
        useMaterial3: false,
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
          color: Colors.white60,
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
      routes: {
        " / ": (context) => CryptoCoinList(title: 'Crypto currencies App'),
        " /detail ": (context) => Detailcoinscreen()
      },
      // initialRoute: '/mainScreen',
      home: const CryptoCoinList(title: 'Crypto currencies app'),
    );
  }
}

class CryptoCoinList extends StatefulWidget {
  const CryptoCoinList({super.key, required this.title});

  final String title;

  @override
  State<CryptoCoinList> createState() => _CryptoCoinListState();
}

class _CryptoCoinListState extends State<CryptoCoinList> {
  void addCrypto(){}
  void toDetailScreen(String navigation){}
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
          //ItemBuilder для ListView
          itemCount: 20,
          itemBuilder: (context, i){
            const coinName = 'sdf';
            const coinCurrencies = 999;
            return Material(
              color: Colors.black54,
              child: ListTile(
                title: Text(coinName?? '...', style: theme.textTheme.bodyMedium,),
                subtitle: Text(coinCurrencies.toString(), style: theme.textTheme.labelSmall,),
                //Навигация на другой экран с аргументами
                onTap: (){
                  Navigator.of(context).pushNamed(" /detail ", arguments:(coinName));
                },
                leading: SvgPicture.asset('assets/svgs/bitcoin.svg', width: 35, height: 35),
                trailing: Icon(Icons.keyboard_arrow_right, size: 30),
              ),
            );
          }),
      //Кнопка
      floatingActionButton: FloatingActionButton(
        onPressed: addCrypto, child: Icon(Icons.add_box_outlined, fontWeight: FontWeight.w200,),
      ),
    );
  }
}
