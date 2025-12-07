import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sad_flutter/profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // leading: Icon(Icons.home),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
        title: Text("Undertaker Project"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: Icon(Icons.person)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: "Add",
        elevation: 50,
        child: Icon(Icons.add),
      ),
      drawer: NavigationDrawer(
        children: [
          DrawerHeader(
            child: UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.green),
              accountName: Text("Name"),
              accountEmail: Text("Email"),
            ),
          ),
          ListTile(
            onTap: () {},
            leading: Icon(Icons.home),
            title: Text("HomePage"),
          ),
          Divider(),
          ListTile(
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return ProfilePage();
                  },
                ),
              );
            },
            leading: Icon(Icons.person),
            title: Text("ProfilePage"),
          ),
        ],
      ),

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            height: 700,
            width: 500,
            margin: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.amber,
              border: Border.all(color: Colors.black, width: 5),
              borderRadius: BorderRadius.all(Radius.circular(50)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Welcome to homepage",
                  style: GoogleFonts.lobster(
                    textStyle: TextStyle(fontSize: 30),
                  ),
                ),
                SizedBox(height: 20),
                Image.asset('assets/images/undertaker.png', height: 200),
                SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) {
                                return ProfilePage();
                              },
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          foregroundColor: Colors.white,
                          // fixedSize: Size(200, 20)
                        ),
                        child: Text("Eleveted"),
                      ),
                      TextButton(onPressed: () {}, child: Text("Texted")),
                      OutlinedButton(onPressed: () {}, child: Text("Outline")),
                    ],
                  ),
                ),
                // SizedBox(height: 20,),
                Container(height: 100, width: 100, color: Colors.blueGrey),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
