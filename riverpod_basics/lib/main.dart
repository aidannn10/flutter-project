import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:riverpod_basics/boredapi/activity_page.dart';


final helloWorld= Provider((ref)=>'hello World');
final counterProvider= StateProvider((ref)=>0);

final randomNumberGenerator=StateNotifierProvider<RandomNumberGenerator,int>((ref)=>RandomNumberGenerator());
final randomNumberGenerator2=NotifierProvider<RandomNumberGenerator2,int>(RandomNumberGenerator2.new);

void main() {
  runApp(const ProviderScope(child:  MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final msg=ref.watch(helloWorld);
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:const ActivityPage(),
    );
  }
}

class MyHomePage extends ConsumerStatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  ConsumerState<ConsumerStatefulWidget> createState()=>_MyHomePageState();



}

class _MyHomePageState extends ConsumerState<MyHomePage> {


  void _incrementCounter() {
    //ref.read(counterProvider.notifier).state++;
  }
  _generateNumber(){
    ref.read(randomNumberGenerator.notifier).generate();
  }

  @override
  Widget build(BuildContext context) {
    final counter= ref.watch(counterProvider);
    final random = ref.watch(randomNumberGenerator2);
    return Scaffold(
      appBar: AppBar(

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        
        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$random',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _generateNumber,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}

class RandomNumberGenerator extends StateNotifier<int>{
  RandomNumberGenerator():super(Random().nextInt(999));
  void generate(){
    state=Random().nextInt(999);

  }

}
class RandomNumberGenerator2 extends Notifier<int>{
  @override
  int build() {
    return Random().nextInt(999);
  }
  void generate(){
    state=Random().nextInt(999);
  }

}
