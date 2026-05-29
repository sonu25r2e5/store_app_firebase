import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthController {
  // we need to firebase auth here .

  final FirebaseAuth _auth = FirebaseAuth.instance;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // create a function inside here
  Future<String> registerNewUser(
    String email,
    String fullName,
    String password,
  ) async {
    String res =
        'Something went wrong'; // res is value some thing went worong .

    try {
      // we want to create the user first in the authentication tab and then in the  cloud firestore we use it.
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      await _firestore.collection('buyers').doc(userCredential.user!.uid).set({
        'fullName': fullName,
        'profileName': '', // remain empty for now
        'email': userCredential.user!.email,
        'uid': userCredential.user!.uid,
        'pinCode': '', // we don't have now so we left emnpty .
        'locality': '',
        'city': '',
        'state': '',
      });

      res = 'success'; // if attributes is successful crteated then we use this.
    } catch (e) {}
    return res;
  }
}



// it will get some times so we nned to adjust the behavior . 
/*
it will be in future because while the user been created we want to entern user by showing 
the lading scrren and fuction will return wieth attributes. of string create a function 
// pass all the fiel inside here 
expected value will be string , 
we need full name and test and data ype string l
last string will be passwordl 
we need use async here 
create a variable to store the possiable erorrs 

registerNewUser(String emial. , string password , String fullName) {
String res = 'something went wrong ';



  try {
  // we want to use it 
  } catch () {
  
  }


}

 */