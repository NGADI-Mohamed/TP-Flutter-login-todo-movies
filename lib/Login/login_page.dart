import 'package:flutter/material.dart';
import 'package:flutter_colle/Login/user.dart';
import 'package:uuid/uuid.dart';

class LoginPage extends StatefulWidget {
  // parameter function : when call this widget LoginPage you should give it a function (user) {}
  final Function(User) onLogin;
  const LoginPage({super.key, required this.onLogin});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  // Controllers
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  // visibility (password)
  bool isObscure = true;

  // Form Validation
  final formKey = GlobalKey<FormState>();

  // login method
  void login(){
    if(formKey.currentState!.validate()){
      final uuid = Uuid();
      User user = User(
        id: uuid.v4(),
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
      );
      // give the user to onLogin function (callback)
      widget.onLogin(user);
      // return back to home page
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // -------------------- App Bar ----------------------
      appBar: AppBar(
        title: Text("Login Page"),
      ),

      // ------------------- Body --------------------------
      body: Padding(
        padding: const EdgeInsets.only(left: 30, right: 30),

        child: Form(
          key: formKey,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              
              // ------------------------ Name ------------------------
              TextFormField(
                controller: nameController,
          
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person),
                  labelText: "Name",
                  hintText: "Enter your name",
                  contentPadding: EdgeInsets.all(10),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey, width: 2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  ),
                ),

                // Name validator
                validator: (value) {
                  if(value == null || value.trim().isEmpty){
                    return 'Veuillez saisir votre nom';
                  } else if(value.length < 2){
                    return 'Minimum 2 caractères';
                  }
                  return null;
                },
              ),
          
              SizedBox(height: 25),
          
              // -------------------- Email -------------------------
              TextFormField(
                controller: emailController,
          
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.email),
                  labelText: "Email",
                  hintText: "Enter your email",
                  contentPadding: EdgeInsets.all(10),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey, width: 2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  ),
                ),

                // Email validator
                validator: (value) {
                  if(value == null || value.trim().isEmpty){
                    return 'Veuillez saisir votre Email';
                  } else if(!RegExp(r'^.+@.+$').hasMatch(value)){
                    return 'Email invalide';
                  }
                  return null;
                },
              ),
          
              SizedBox(height: 25),
          
              // -------------------- Password -----------------------
              TextFormField(
                controller: passwordController,
                obscureText: isObscure,
          
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock),
                  labelText: "Password",
                  hintText: "Enter your password",
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isObscure = !isObscure;
                      });
                    }, 
                    icon: Icon(isObscure ? Icons.visibility : Icons.visibility_off),
                  ),
                  contentPadding: EdgeInsets.all(10),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey, width: 2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.red, width: 2),
                  ),
                ),

                // Name validator
                validator: (value) {
                  if(value == null || value.trim().isEmpty){
                    return 'Veuillez saisir votre password';
                  } else if(value.length < 6){
                    return 'Minimum 6 caractères';
                  }
                  return null;
                },
              ),
          
              SizedBox(height: 25),
          
              // ------------------ Login Button -----------------
              ElevatedButton(
                onPressed: login, 
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 3,
                ),
                child: Text(
                  "Login",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
          
            ],
          ),
        ),
      ),

    );
  }
}