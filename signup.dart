import 'package:be/Medical/navigation_page.dart';
import 'package:be/ambulancepannal/ambulance_navigate.dart';
import 'package:be/physiotherapy/physiotherapy.dart';
import 'package:be/screens/login.dart';
import 'package:flutter/material.dart';

import '../Doctorpannel/navigation.dart';
import '../nurisingpannal/navgate.dart';
import '../pathologypannel/pathology.dart';

class SignUp extends StatefulWidget {
  const SignUp({Key? key}) : super(key: key);

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController dateinput = TextEditingController();

  //text editing controller for text field
  String dropdownvalue = 'Doctor';
  var items = [
    'Doctor',
    'Pathology',
    'Ambulance',
    'Nursing',
    'Pharmacy',
    'Physiotherapy',
  ];

  @override
  void initState() {
    dateinput.text = ""; //set the initial value of text field
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            'Sign Up',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFF689df7),
            ),
          ),
          leading: IconButton(
              onPressed: () {
                Navigator.pushReplacement(context,
                    MaterialPageRoute(builder: (context) => const LoginPage()));
              },
              icon: const Icon(
                Icons.arrow_back,
                color: Color(0xFF689df7),
              )),
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        body: SafeArea(
            child: SingleChildScrollView(
                child: Column(children: [
          Container(
              // padding: const EdgeInsets.only(left: 10),
              alignment: Alignment.topCenter,
              child: Image.asset(
                'assets/images/rafiki.png',
                height: 200,
                width: 200,
              )),
          Container(
            margin: const EdgeInsets.fromLTRB(30, 30, 30, 0),
            //width: 300,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 1),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: const Color(0xFF4385f5), width: 1)),
            child: DropdownButtonHideUnderline(
              child: DropdownButton(
                  value: dropdownvalue,
                  isExpanded: true,
                  iconSize: 30,
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.black,
                  ),
                  items: items.map((String items) {
                    return DropdownMenuItem(
                      value: items,
                      child: Text(items),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      dropdownvalue = newValue!;
                    });
                    // Fluttertoast.showToast(
                    //     msg: dropdownvalue,
                    //     toastLength: Toast.LENGTH_SHORT,
                    //     gravity: ToastGravity.CENTER,
                    //     timeInSecForIosWeb: 1,
                    //     backgroundColor: Colors.red,
                    //     textColor: Colors.white,
                    //     fontSize: 16.0
                    // );
                    //   if(dropdownvalue == 'Doctor'){
                    //     Navigator.push(context,
                    //         MaterialPageRoute(builder: (_) => const LoginPage()));
                    //   }else if(dropdownvalue == ''){}
                    // },
                  }),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
              padding: const EdgeInsets.fromLTRB(30, 10, 30, 0),
              child: TextField(
                //style: const TextStyle(height: 0.4),
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                            width: 1, color: Color(0xFF4385f5)),
                        borderRadius: BorderRadius.circular(20)),
                    enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                            width: 1, color: Color(0xFF4385f5)),
                        borderRadius: BorderRadius.circular(20)),
                    border: OutlineInputBorder(
                        borderSide: const BorderSide(
                            width: 1, color: Color(0xFF4385f5)),
                        borderRadius: BorderRadius.circular(20)),
                    hintText: ('Name'),
                    contentPadding: EdgeInsets.only(top: 10, left: 10)),
              )),
          Container(
              padding: const EdgeInsets.fromLTRB(30, 10, 30, 0),
              child: TextField(
                // style: const TextStyle(height: 0.4),
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                            width: 1, color: Color(0xFF4385f5)),
                        borderRadius: BorderRadius.circular(20)),
                    enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                            width: 1, color: Color(0xFF4385f5)),
                        borderRadius: BorderRadius.circular(20)),
                    border: OutlineInputBorder(
                        borderSide: const BorderSide(
                            width: 1, color: Color(0xFF4385f5)),
                        borderRadius: BorderRadius.circular(20)),
                    hintText: ('Mobile Number'),
                    contentPadding: EdgeInsets.only(top: 10, left: 10)),
              )),
          Container(
              padding: const EdgeInsets.fromLTRB(30, 10, 30, 0),
              child: TextField(
                //  style: const TextStyle(height: 0.4),
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                            width: 1, color: Color(0xFF4385f5)),
                        borderRadius: BorderRadius.circular(20)),
                    enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                            width: 1, color: Color(0xFF4385f5)),
                        borderRadius: BorderRadius.circular(20)),
                    border: OutlineInputBorder(
                        borderSide: const BorderSide(
                            width: 1, color: Color(0xFF4385f5)),
                        borderRadius: BorderRadius.circular(20)),
                    hintText: ('Gender'),
                    contentPadding: EdgeInsets.only(top: 10, left: 10)),
              )),
          Container(
              padding: const EdgeInsets.fromLTRB(30, 10, 30, 0),
              child: TextField(
                //style: const TextStyle(height: 0.4),
                decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                            width: 1, color: Color(0xFF4385f5)),
                        borderRadius: BorderRadius.circular(20)),
                    enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                            width: 1, color: Color(0xFF4385f5)),
                        borderRadius: BorderRadius.circular(20)),
                    border: OutlineInputBorder(
                        borderSide: const BorderSide(
                            width: 1, color: Color(0xFF4385f5)),
                        borderRadius: BorderRadius.circular(20)),
                    hintText: ('Email'),
                    contentPadding: EdgeInsets.only(top: 10, left: 10)),
              )),
          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              height: 40,
              width: 200,
              decoration: BoxDecoration(
                  color: const Color(0xFF689df7),
                  borderRadius: BorderRadius.circular(20)),
              child: TextButton(
                onPressed: () {
                  if (dropdownvalue == 'Doctor') {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const NavigationPages()));
                  } else if (dropdownvalue == 'Nursing') {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const NurseNavigate()));
                  } else if (dropdownvalue == 'Physiotherapy') {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const Physiotherapy()));
                  } else if (dropdownvalue == 'Pathology') {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const PathologyPage()));
                  } else if (dropdownvalue == 'Ambulance') {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const AmbulancePage()));
                  } else if (dropdownvalue == 'Pharmacy') {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const MedicalNavigation()));
                  }
                },
                child: const Text(
                  'Sign Up',
                  style: TextStyle(fontSize: 14, color: Colors.white),
                ),
              ),
            ),
          ),
        ]))));
  }
}
