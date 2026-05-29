// use a stfull widget
import 'package:app/controller/auth_controller.dart';
import 'package:app/views/screens/authentication/login_screen.dart';
import 'package:flutter/material.dart';
// import 'package:googlefonts';
// import 'package:goo';
import 'package:google_fonts/google_fonts.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _registerScreenState();
}

class _registerScreenState extends State<RegisterScreen> {
  // we define bool value here so that we can get further use in code.
  bool _isObsecured = true;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late String fullName;
  late String email;
  late String password;

  final AuthController _authController = AuthController();

  // create a function wchic is found in authcontrler called registerUser
  Future<void> registerUser() async {
    // buildContext tells the current positon of the app
    BuildContext localContext = context;

    String res = await _authController.registerNewUser(
      email,
      fullName,
      password,
    );
    if (res == 'success') {
      Future.delayed(Duration.zero, () {
        Navigator.push(
          localContext,
          MaterialPageRoute(
            builder: (context) {
              return LoginScreen();
            },
          ),
        );
        ScaffoldMessenger.of(localContext).showSnackBar(
          SnackBar(content: Text('Congralutations Your App has beenn created')),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Create your account',
                  style: GoogleFonts.getFont(
                    'Lato',
                    color: Color(0xFF0d120E),
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.4,
                    fontSize: 25,
                  ),
                ),
                SizedBox(height: 17),
                // Divider(),
                Text(
                  'Explorer the world with our app it\'s let u  book the best \n possible hotels around you  ',
                ),
                // Divider(),
                SizedBox(height: 17),

                // it is for the images widget remeber that .
                Image.asset(
                  'assets/images/Illustration.png',
                  width: 200,
                  height: 200,
                ),
                // it is align widget
                SizedBox(height: 17),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    'Full name',
                    style: GoogleFonts.getFont(
                      'Nunito Sans',
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
                TextFormField(
                  onChanged: (value) {
                    fullName = value;
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "enter you full name";
                    } else {
                      return null;
                    }
                  },
                  // obscureText: _isObsecured,
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    labelText: 'Enter your full name inside it ',
                    labelStyle: GoogleFonts.getFont(
                      'Nunito Sans',
                      fontSize: 12,
                      letterSpacing: 1,
                    ),
                    // email padding
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Image.asset(
                        'assets/icons/user.jpeg',
                        width: 9,
                        height: 9,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 17),

                Align(
                  alignment: Alignment.center,
                  child: Text(
                    'Email',
                    style: GoogleFonts.getFont(
                      'Nunito Sans',
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
                TextFormField(
                  onChanged: (value) {
                    email = value;
                  },
                  // obscureText: _isObsecured,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "enter you email";
                    } else {
                      return null;
                    }
                  },
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    labelText: 'Enter your email inside here nicely ',
                    labelStyle: GoogleFonts.getFont(
                      'Nunito Sans',
                      fontSize: 12,
                      letterSpacing: 1,
                    ),
                    // email padding
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Image.asset(
                        'assets/icons/email.png',
                        width: 9,
                        height: 9,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 12),
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    'Password',
                    style: GoogleFonts.getFont(
                      'Lato',
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
                TextFormField(
                  onChanged: (value) {
                    password = value;
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "enter you password";
                    } else {
                      return null;
                    }
                  },
                  obscureText: _isObsecured,
                  decoration: InputDecoration(
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                    focusedBorder: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    labelText: 'Enter your password wisely and carefully ',
                    labelStyle: GoogleFonts.getFont(
                      'Nunito Sans',
                      fontSize: 12,
                      letterSpacing: 1,
                    ),
                    // password padding
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Image.asset(
                        'assets/icons/password.png',
                        width: 9,
                        height: 9,
                      ),
                    ),
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: IconButton(
                        icon: Icon(
                          _isObsecured
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            _isObsecured = !_isObsecured;
                          });
                        },
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 18),
                InkWell(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      registerUser();
                    }
                  },
                  child: Container(
                    width: 319,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(9),
                      gradient: LinearGradient(
                        colors: [
                          Color.fromARGB(205, 23, 3, 202),
                          Color.fromARGB(168, 34, 6, 147),
                          Color.fromARGB(91, 2, 18, 78),
                        ],
                      ),
                    ),
                    child: Stack(
                      children: [
                        //first circule
                        Positioned(
                          left: 283,
                          top: 20,
                          child: Opacity(
                            opacity: 0.5,
                            child: Container(
                              width: 62,
                              height: 62,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 12,
                                  color: Color(0xFF103DE5),
                                ),
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                          ),
                        ),

                        // next position
                        Positioned(
                          left: 303,
                          top: 38,
                          // top: 29,
                          child: Opacity(
                            opacity: 0.6,
                            child: Container(
                              width: 11,
                              height: 10,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 8,
                                  color: Color.fromARGB(212, 217, 217, 217),
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ),
                        ),
                        // fourth circle
                        Positioned(
                          left: 281,
                          top: -10,
                          child: Opacity(
                            opacity: 0.3,
                            child: Container(
                              width: 20,
                              height: 20,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 10,
                                  color: Color.fromARGB(255, 237, 231, 237),
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),

                        Center(
                          child: Text(
                            'Sign Up ',
                            style: GoogleFonts.getFont(
                              'Lato',
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account',
                      style: GoogleFonts.roboto(
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return LoginScreen();
                            },
                          ),
                        );
                      },
                      child: Text(
                        '\tSign In',
                        style: GoogleFonts.roboto(color: Color(0xFF103DE5)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
