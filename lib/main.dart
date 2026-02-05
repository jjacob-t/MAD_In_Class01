import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 4,
        child: _TabsNonScrollableDemo(),
      ),
    );
  }
}

class _TabsNonScrollableDemo extends StatefulWidget {
  @override
  __TabsNonScrollableDemoState createState() => __TabsNonScrollableDemoState();
}

class __TabsNonScrollableDemoState extends State<_TabsNonScrollableDemo>
    with SingleTickerProviderStateMixin, RestorationMixin {
  late TabController _tabController;

  final RestorableInt tabIndex = RestorableInt(0);

  @override
  String get restorationId => 'tab_non_scrollable_demo';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(tabIndex, 'tab_index');
    _tabController.index = tabIndex.value;
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      initialIndex: 0,
      length: 4,
      vsync: this,
    );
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
// For the To do task hint: consider defining the widget and name of the tabs here
    final tabs = ['Tab 1', 'Tab 2', 'Tab 3', 'Tab 4'];

    return Scaffold(
      bottomNavigationBar: BottomAppBar(
        color: const Color.fromARGB(255, 234, 234, 234),
        child: Text('Bottom App Bar', style: TextStyle(
                    color: Colors.black, 
                    fontWeight: FontWeight.bold, 
                    fontSize: 15))
      ),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Tabs Demo',
        ),
        bottom: TabBar(
          controller: _tabController,
          
          isScrollable: false,
          tabs: [
            Tab(child: Text('Tab 1')),
            Tab(child: Text('Tab 2')),
            Tab(child: Text('Tab 3')),
            Tab(child: Text('Tab 4')),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
// hint for the to do task:Considering creating the different for different tabs
            Tab(child: GestureDetector(
              onTap: () {
                showDialog(context: context, builder: (context) => AlertDialog(
                  title: Text('Alert'),
                  content: Text('Alert message'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context),
                    child: Text('OK')
                    ),
                  ],
                ),
              );
            },
            child: Container(
              color:Color.fromARGB(255, 220, 239, 255), 
              width:double.infinity, 
              height:double.infinity, 
              child: Center(child: 
                Text('Tap for alert dialog', 
                  style: TextStyle(
                    color: const Color.fromARGB(255, 37, 85, 38), 
                    fontWeight: FontWeight.bold, 
                    fontSize: 25)
                ),
              ),
            ),
            ),
            ),

            Tab(child: Container(
              padding: EdgeInsets.all(16),
              color: const Color.fromARGB(255, 255, 225, 223),
              child: Column(
                children: [
                  Center(child: Image.network(
                    'https://i.pinimg.com/736x/ed/3a/17/ed3a179b2221e75f61a3a1682c26f820.jpg',
                    width:300,
                    height:300,
                  ),
                  ),
                  SizedBox(
                    width: 350,
                    child: TextField(
                      decoration: InputDecoration(
                      hintText: 'Input Text Field',
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ),
            Tab(child: Container(
              width: double.infinity,
              height: double.infinity,
              color: const Color.fromARGB(255, 246, 211, 255),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text('Button pressed in ${tabs[2]}!'),
                      ),
                      );
                    },
                    child: const Text('Click me'),
                  ),
                ],
              ),
            ),
            ),
            Tab(child: Container(
              width: double.infinity,
              height: double.infinity,
              color: const Color.fromARGB(255, 250, 255, 222),
              child: ListView(
              padding: const EdgeInsets.all(8),
              children: [
                Card(
                  child: ListTile(
                    title: Text('Item 1'),
                    subtitle: Text('Details about Item 1'),
                  ),
                ),
                Card(
                  child: ListTile(
                    title: Text('Item 2'),
                    subtitle: Text('Details about Item 2'),
                  ),
                ),
              ],
              ),
            ),
            ),
        ],
      ),
    );
  }
}

