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
        child: Text('Bottom App Bar')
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
            Tab(child: Container(
              color:Color.fromARGB(255, 220, 239, 255), 
              width:double.infinity, 
              height:double.infinity, 
              child: Center(child: 
                Text('Tab 1', 
                  style: TextStyle(
                    color: const Color.fromARGB(255, 37, 85, 38), 
                    fontWeight: FontWeight.bold, 
                    fontSize: 25)
                ),
              ),
            )
            ),
            Tab(child: Text('Tab 2'),),
            Tab(child: Text('Tab 3'),),
            Tab(child: Text('Tab 4'),),
        ],
      ),
    );
  }
}

