import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import './receiver_home_screen.dart';

class ConfirmOrderScreen extends StatefulWidget {
  static const routeName = 'confirm-order-screen';

  @override
  _ConfirmOrderScreenState createState() => _ConfirmOrderScreenState();
}

class _ConfirmOrderScreenState extends State<ConfirmOrderScreen> {
  Map<String, dynamic> userData = {};

  @override
  Widget build(BuildContext context) {
    userData =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;

    return Scaffold(
      body: Container(
          child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Donation claimed successfully!',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 5,
            ),
            Center(
                child: Icon(Icons.check_circle_outline,
                    size: 150, color: Colors.green)),
            SizedBox(
              height: 10,
            ),
            InkWell(
              onTap: () {
                Navigator.of(context)
                    .popAndPushNamed(ReceiverHomeScreen.routeName);
              },
              child: Container(
                height: 50,
                child: Center(
                  child: Text(
                    'Continue Recieving',
                    style: TextStyle(fontSize: 15),
                  ),
                ),
                width: 1000,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(18),
                ),
                // child: ElevatedButton(
                //     style: ButtonStyle(
                //         backgroundColor:
                //             MaterialStateProperty.all<Color>(Colors.grey[200]!)),
                //     onPressed: () {
                //       Navigator.of(context)
                //           .popAndPushNamed(ReceiverHomeScreen.routeName);
                //     },
                //     child: Text(
                //       'Continue Recieving',
                //       style: TextStyle(fontSize: 15),
                //     )),
              ),
            ),
            SizedBox(
              height: 4,
            ),
            InkWell(
              onTap: () async {
                final user = await FirebaseAuth.instance.currentUser!;
                var user11 = await FirebaseFirestore.instance
                    .collection('receiver')
                    .doc(user.uid)
                    .get();
                String username1 = user11['username'];

                await FirebaseFirestore.instance
                    .collection('donors')
                    .doc(userData['userId'])
                    .collection('orders')
                    .doc(userData['id'])
                    .update({
                  'status': false,
                  'orderconfirmed': "Not yet confirmed",
                });
                await FirebaseFirestore.instance
                    .collection('orders')
                    .doc(userData['id'])
                    .update({
                  'status': false,
                  'orderconfirmed': 'Not yet confirmed',
                });
                await FirebaseFirestore.instance
                    .collection('receiver')
                    .doc(userData['receiverId'])
                    .collection('past orders')
                    .doc(userData['id'])
                    .delete();
                Navigator.of(context)
                    .popAndPushNamed(ReceiverHomeScreen.routeName);
              },
              child: Container(
                height: 50,
                child: Center(
                    child: Text(
                  'Cancel Donation',
                  style: TextStyle(fontSize: 15, color: Colors.white),
                )),
                width: 1000,
                decoration: BoxDecoration(
                  color: Colors.red,
                  border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.circular(18),
                ),
                // child: ElevatedButton(
                //   style: ButtonStyle(
                //       backgroundColor:
                //           MaterialStateProperty.all<Color>(Colors.red)),
                //   onPressed: () async {
                //     await FirebaseFirestore.instance
                //         .collection('donors')
                //         .doc(userData['userId'])
                //         .collection('orders')
                //         .doc(userData['id'])
                //         .update({
                //       'status': false,
                //       'orderconfirmed': "Not yet Confirmed",
                //     });
                //     await FirebaseFirestore.instance
                //         .collection('orders')
                //         .doc(userData['id'])
                //         .update({
                //       'status': false,
                //     });
                //     await FirebaseFirestore.instance
                //         .collection('receiver')
                //         .doc(userData['receiverId'])
                //         .collection('past orders')
                //         .doc(userData['id'])
                //         .delete();
                //     Navigator.of(context)
                //         .popAndPushNamed(ReceiverHomeScreen.routeName);
                //   },
                //   child: Text(
                //     'Cancel Donation',
                //     style: TextStyle(fontSize: 15, color: Colors.white),
                //   ),
                // ),
              ),
            ),
          ],
        ),
      )),
    );
  }
}
