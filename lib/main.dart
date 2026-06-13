
// StatelessWidget: data change হলেও UI auto update trigger নেই
// StatefulWidget: setState() দিয়ে UI rebuild trigger করা যায়


import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp ({super.key});

  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => LoginPage(),
        '/home': (context) => HomePage(),
        '/tabBar': (context) => tabBarPage(),
        '/bottom': (context) => bottomPage(),
      },
    );
  }
}


class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() {
    return _LoginPageState();
  }
}


/* ----------------- Controller ---------------- */
class _LoginPageState extends State<LoginPage> {
  final TextEditingController controller = TextEditingController();

  // 👉 build() এর ওপরে রাখা যায়: ***
  // function
  // variable
  // controller
  // async logic
  // validation
  // helper widget builder

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void login(){
    if(controller.text.isEmpty){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Enter name")),
      );
      return;
    }
    Navigator.pushReplacementNamed(context, '/home',
      arguments: controller.text,
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            TextField(
              controller: controller,
              decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Name",
                  hintText: "Enter your name input",
                  enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.green,
                        width: 2,
                      )
                  )
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: login,
              child: const Text("Login"),
            )
          ],
        ),
      ),
    );
  }
}




/* ---------------- HOME (STATEFUL - setState DEMO) ---------------- */
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() {
    return _HomePageState();
  }
}


class _HomePageState extends State<HomePage> {
  String statusText = "Normal Mode";

  @override
  Widget build(BuildContext context) {
    final name = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(title: Text("Home - $name")),

      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(name),
              accountEmail: const Text("user@email.com"),
              currentAccountPicture: const CircleAvatar(
                child: Icon(Icons.person),
              ),
            ),


            ListTile(
              title: Text("tab Bar"),
              subtitle: Text("Tab Bar Working"),
              onTap: (){
                Navigator.pushNamed(context, '/tabBar');
              },
            ),

            ListTile(
              title: const Text("Logout"),
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
              },
            ),

            ListTile(
              title: Text("Bottom Page"),
              subtitle: Text("bottom Page work"),
              onTap: () {
                Navigator.pushReplacementNamed(context, '/bottom');
              },
            ),


            // 🔥 NEW: setState demo item
            ListTile(
              title: const Text("Ch Mode (setState) refresh"),
              subtitle: Text(statusText),
              leading: const Icon(Icons.refresh),

              onTap: () {
                // StatefulWidget:- setState() দিয়ে UI rebuild trigger করা যায়
                setState(() {
                  if (statusText == "Normal Mode") {
                    statusText = "Dark Mode";
                  }
                  else if (statusText == "Dark Mode") {
                    statusText = "Battery Saver";
                  }
                  else if (statusText == "Battery Saver") {
                    statusText = "High Performance";
                  }
                  else if (statusText == "High Performance") {
                    statusText = "Focus Mode";
                  }
                  else {
                    statusText = "Normal Mode";
                  }
                });
              },
            ),

          ],
        ),
      ),

      body: Center(
        child: Text(
          "Welcome $name \n $statusText",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
/* ----------------- end home page ------------------ */





/*----------------- Tab Bar/TabBarView------------------- */
class tabBarPage extends StatefulWidget {
  tabBarPage ({super.key});

  State<tabBarPage> createState(){
    return _tabBarPage();
  }
}


class _tabBarPage extends State<tabBarPage> with SingleTickerProviderStateMixin{
  late TabController _tabController;

  void initState(){
    _tabController = TabController(length: 3, vsync: this, initialIndex: 2);
    super.initState();
  }

  Widget build(BuildContext context){
    return Scaffold(
        appBar: AppBar(
          title: Text("tap Bar"),
          backgroundColor: Colors.orange,

          bottom: TabBar(
            controller: _tabController,

            indicator: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(5),
            ),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.purple,

            tabs: [
              Tab(icon: Icon(Icons.home),
                text: "Home",),
              Tab(icon: Icon(Icons.favorite_rounded),
                text: "Favorite",),
              Tab(icon: Icon(Icons.settings),
                text: "Setting",),
            ],
          ),
        ),


        body: TabBarView(
            controller: _tabController, // TabBar_TabBarView connect _tabController
            children:[
              Container(
                child: Column(
                  children: [
                    TextField(
                      decoration:InputDecoration(
                          labelText: "Name",
                          hintText: "Enter your name",
                          helperText: "Your Name",

                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide(
                                color: Colors.green,
                                width: 31,
                              )
                          )
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                height: 100,
                width: 100,
                color: Colors.green,
                child: Text("Favorite"),
              ),
              Container(
                height: 100,
                width: 100,
                color: Colors.blue,
                child: Text("Engineer"),
              ),
            ])
    );
  }
}
/*--------------------------- end TabBar/TabBarView page ----------------------------- */





/*-------------------- bottomNavigationBar/NavigationDestination ------------------------*/
class bottomPage extends StatefulWidget {
  const bottomPage ({super.key});

  State<bottomPage> createState(){
    return _BottomPageWork();
  }
}

class _BottomPageWork extends State<bottomPage>{
  int selectedIndex1 = 2;
  List<Widget> screensVariable = [
    Center(child: Text("Home Screen",)),
    Center(child: Text("Search Screen")),
    Center(child: Text("Profile Screen")),
  ];

  Widget build(BuildContext context){
    return Scaffold(
      body: screensVariable[selectedIndex1],

      bottomNavigationBar: NavigationBar(
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: "Search",
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],

        // যে tab-এ click করা হয়েছে তার index save করো, push selectedIndex1
        onDestinationSelected: (int index){
          selectedIndex1 = index;
          setState(() {

          });
        }
      ),


    );
  }
}

