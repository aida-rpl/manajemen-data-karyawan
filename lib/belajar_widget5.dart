import 'package:flutter/material.dart';
import 'package:projek_1_aidakeke/tab/computer.dart';
import 'package:projek_1_aidakeke/tab/headset.dart';
import 'package:projek_1_aidakeke/tab/radio.dart';
import 'package:projek_1_aidakeke/tab/smartphone.dart';

class Tabbar extends StatefulWidget {
  const Tabbar({super.key});

  @override
  State<Tabbar> createState() => _TabbarState();
}

class _TabbarState extends State<Tabbar>
with SingleTickerProviderStateMixin {
  late TabController _controller;
  @override

  void initState() {
    // TODO: implement initState
    _controller = new TabController(length: 4, vsync: this);
    super.initState();
  }
  @override
  void dispose() {
    // TODO: implement dispose
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Data Electronic'),
          backgroundColor: Colors.blueAccent,
          bottom: TabBar(
          tabs: [
          Tab(icon: Icon(Icons.computer), text: ('Computer')), 
          Tab(icon: Icon(Icons.radio), text: ('Radio')),
          Tab(icon: Icon(Icons.headset), text: ('Headset')),
          Tab(icon: Icon(Icons.smartphone), text: ('Smartphone'))],
          controller: _controller,
          ),
        ),
        body: TabBarView(
          controller: _controller,
          children: [
            Computer(),
            TabRadio(),
            Headset(),
            Smartphone()
          ],
        ),
        bottomNavigationBar: TabBar(
          tabs:[
            Tab(icon: Icon(Icons.computer), text: ('Computer')), 
            Tab(icon: Icon(Icons.radio), text: ('Radio')),
            Tab(icon: Icon(Icons.headset), text: ('Headset')),
            Tab(icon: Icon(Icons.smartphone), text: ('Smartphone'))
          ],

          controller: _controller,
          labelColor: Colors.pink[300],
          unselectedLabelColor: Colors.purple[100],
          ),
      ),
    );
  }
}