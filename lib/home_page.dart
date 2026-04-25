import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text(
          "Home",
          style: TextStyle(color: Colors.yellowAccent),
        ),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.account_circle)),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        tooltip: "Add Item",
        child: const Icon(Icons.edit),
      ),

      drawer: NavigationDrawer(
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text("Md. Mohsin Ibn Aftab"),
            accountEmail: Text("student1@email.com"),
          ),
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text("Dashboard"),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Settings"),
            onTap: () {},
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            const Text(
              "Hello 63 B",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const Text("Welcome back!"),

            const SizedBox(height: 20),

            Center(
              child: SizedBox(
                height: 180,
                width: 180,
                child: Card(
                  elevation: 8,
                  color: Colors.amberAccent,
                  child: Center(
                    child: Image.asset("images/lus.jpg"),
                  ),
                ),
              ),
            ),

            Container(
              height: 280,
              width: 280,
              alignment: Alignment.center,
              padding: const EdgeInsets.all(15),
              margin: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                color: Colors.lightBlue[100],
                border: Border.all(color: Colors.deepPurple, width: 3),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Image.network(
                "https://media.istockphoto.com/id/1146517111/photo/taj-mahal-mausoleum-in-agra.jpg?s=1024x1024&w=is&k=20&c=ATqBHzO_cgsU8v6plHxVHTgE8zgK0BfEGzixY6JYg-c=",
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}