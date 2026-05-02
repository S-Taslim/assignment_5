import 'package:flutter/material.dart';
import 'package:taslim_194/coverter_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("HomePage"),

        backgroundColor: Color.fromARGB(210, 114, 61, 95),
        foregroundColor: const Color.fromARGB(255, 230, 225, 225),
        leading: Icon(Icons.home),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(60),
              child: Text(
                "Hello 63E",
                style: TextStyle(color: Colors.cyan, fontSize: 30),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                "Welcome to our class",
                style: TextStyle(color: Colors.cyan, fontSize: 20),
              ),
            ),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return ConverterPage(); 
                        },
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white,
                  ),
                  child: Text("Converter Page"),
                ),
                SizedBox(width: 10),
                OutlinedButton(onPressed: () {}, child: Text("OutlinedButton")),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(side: BorderSide()),
                    child: Text("TextButton"),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 200,
              width: 200,

              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(50),
                ),
                color: Colors.amber,
                child: Center(
                  child: Image.asset(
                    "assets/images/flutter.jpg",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Image.network(
              "https://images.pexels.com/photos/31256342/pexels-photo-31256342.jpeg?cs=srgb&dl=pexels-optical-chemist-340351297-31256342.jpg&fm=jpg",
              height: 200,
              width: 300,
            ),

            Container(
              width: 300,
              height: 400,
              padding: EdgeInsets.all(20),
              margin: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blueGrey,
                border: Border.all(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  width: 5,
                ),
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
              child: Text("I am container!!!"),
              alignment: Alignment.center,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
        onPressed: () {},
        child: Icon(Icons.add),
      ),
      endDrawer: NavigationDrawer(
        children: [
          ListTile(
            leading: Icon(Icons.home),
            title: Text("HomePage"),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text("Settings"),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text("ProfilePage"),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
