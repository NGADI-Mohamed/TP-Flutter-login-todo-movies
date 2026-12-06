import 'package:flutter/material.dart';
import 'package:flutter_colle/Login/login_page.dart';
import 'package:flutter_colle/Login/user.dart';
import 'package:flutter_colle/Movies_app/pages/movies_page.dart';
import 'package:flutter_colle/ToDo_app/todo_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // variables
  bool isAuthenticated = false;
  User? currentUser;

  // goLogin method
  void goLogin(){
    Navigator.push(
      context, MaterialPageRoute(
        builder: (context) => LoginPage(
          onLogin: (user){
            setState(() {
              isAuthenticated = true;
              currentUser = user;
            });
          } )
      ),
    );
  }

  // logout method
  void logout(){
    setState(() {
      isAuthenticated = false;
      currentUser = null;
    });
    // close the menu
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      // -------------------- App Bar ----------------------
      appBar: AppBar(
        title: Text(
          "Home Page",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green,
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
      ),

      // ------------------- Body ---------------------------
      body: Center(
        child: Text(
          isAuthenticated
          ? "Bienvenue ${currentUser!.name}"
          : "Veuillez vous connecter",
          style: TextStyle(fontSize: 20),
        ),
      ),

      // --------------------- Drawer Menu ------------------------
      drawer: Drawer(
        child: ListView(
          children: [
            
            // After login
            if(isAuthenticated) ...[
              // Header
              UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.blue,
                ),
                accountName: Text(currentUser!.name), 
                accountEmail: Text(currentUser!.email),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.white,

                  child: Text(
                    currentUser!.getInitials(), 
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              // Menu Items
              ListTile(
                leading: Icon(Icons.logout),
                title: Text("Logout"),
                onTap: logout,
              ),

              ListTile(
                leading: Icon(Icons.task_outlined),
                title: Text("To-Do App"),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => TodoPage()));
                },
              ),

              ListTile(
                leading: Icon(Icons.movie_sharp),
                title: Text("Movies App"),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => MoviesPage()));
                },
              )
            ]

            // Before login (After logout)
            else ...[
              // Header
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.blue,
                ),
                child: Text(
                  "Menu",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                  ),
                ),
              ),

              // Menu Items
              ListTile(
                leading: Icon(Icons.login),
                title: Text("Login"),
                onTap: () {
                  Navigator.pop(context);
                  goLogin();
                },
              )
            ],

          ],
        ),
      ),

    );
  }
}