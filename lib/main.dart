import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 4, // CHANGED to 4 tabs
        child: TabsDemo(),
      ),
    );
  }
}

class TabsDemo extends StatefulWidget {
  const TabsDemo({super.key});

  @override
  _TabsDemoState createState() => _TabsDemoState();
}

class _TabsDemoState extends State<TabsDemo>
    with SingleTickerProviderStateMixin, RestorationMixin {

  late TabController _tabController;
  final RestorableInt tabIndex = RestorableInt(0);

  @override
  String get restorationId => 'tabs_demo';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(tabIndex, 'tab_index');
    _tabController.index = tabIndex.value;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(() {
      setState(() {
        tabIndex.value = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    tabIndex.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final tabs = ['Tab 1', 'Tab 2', 'Tab 3', 'Tab 4'];

    return Scaffold(
      appBar: AppBar(
        title: Text('Tabs Demo'),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: 'Tab 1'),
            Tab(text: 'Tab 2'),
            Tab(text: 'Tab 3'),
            Tab(text: 'Tab 4'),
          ],
        ),
      ),

      // BOTTOM APP BAR 
      bottomNavigationBar: BottomAppBar(
        color: Colors.blueGrey,
        child: Container(
          height: 50,
          child: Center(
            child: Text(
              "Bottom App Bar",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: [

          // TAB 1
          Container(
            color: Colors.lightBlue[100],
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Text(
                    "Welcome to Tab 1",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 20),

                  ElevatedButton(
                    child: Text("Show Alert Dialog"),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Text("Hello!"),
                            content: Text("This is an Alert Dialog in Tab 1"),
                            actions: [
                              TextButton(
                                child: Text("OK"),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              )
                            ],
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          // TAB 2 
          Container(
            color: Colors.green[100],
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Padding(
                  padding: EdgeInsets.all(16),
                  child: TextField(
                    decoration: InputDecoration(
                      labelText: "Enter your name",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                Image.network(
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRKVgZMkDm1Y7eEaubYhueLLR5vmdFG39Kgqg&s',
                  width: 150,
                  height: 150,
                ),
              ],
            ),
          ),

          // TAB 3
          Container(
            color: Colors.purple[100],
            child: Center(
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Button pressed in Tab 3!'),
                    ),
                  );
                },
                child: Text('Click me'),
              ),
            ),
          ),

          // TAB 4
          Container(
            color: Colors.orange[100],
            child: ListView(
              padding: EdgeInsets.all(16),
              children: [

                Card(
                  elevation: 5,
                  child: ListTile(
                    title: Text('Item 1'),
                    subtitle: Text('Milk'),
                  ),
                ),

                SizedBox(height: 10),

                Card(
                  elevation: 5,
                  child: ListTile(
                    title: Text('Item 2'),
                    subtitle: Text('Cereal'),
                  ),
                ),

                SizedBox(height: 10),

                Card(
                  elevation: 5,
                  child: ListTile(
                    title: Text('Item 3'),
                    subtitle: Text('Toilet Paper'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
