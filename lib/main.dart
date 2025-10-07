//import 'package:app1/welcome_page.dart';

import 'package:Bhojan/screens/about.dart';
import 'package:Bhojan/screens/ongoing_orders.dart';
import 'package:Bhojan/screens/profile.dart';
import 'package:Bhojan/screens/yourorder.dart';
import 'package:Bhojan/sign_in.dart';
import 'package:Bhojan/spashScreen.dart';
import 'package:Bhojan/splash_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import './screens/about1.dart';
import './screens/add_order.dart';
import './screens/confirm_order_screen.dart';
import './screens/donation_detail_screen.dart';
import './screens/donor_main.dart';
import './screens/feedback_screen.dart';
import './screens/past_orders_details.dart';
import './screens/pastorders.dart';
import './screens/receiver_home_screen.dart';
import './screens/tick.dart';
import './widgets/tabs.dart';
//import './sign_up.dart';

// void main() => runApp(MyApp());
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // bool? isDonor;
  bool isLoading = false;

  /* Future<void> check1() async {
    final user = await
     setState(() {
       isLoading=true;
     });
      final user=await FirebaseAuth.instance.currentUser();
    var userData =
        await Firestore.instance.collection('users').document(user.uid).get().then((value) {
          setState(() {
             isDonor=value['Donor'];
          });

        }).whenComplete(() {
           setState(() {
             print(isDonor);
       isLoading=false;
     });
        });


  }*/

  Future getData() async {
    await Future.delayed(
      const Duration(seconds: 1),
    );
    return FirebaseAuth.instance.currentUser;
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Share',
      theme: ThemeData(
        fontFamily: 'Raleway',
      ),
      home: StreamBuilder(
          stream: FirebaseAuth.instance.authStateChanges(),
          builder: (ctx, snapshot) {
            if (snapshot.hasData) {
              return FutureBuilder(
                future: getData(),
                builder: (ctx, futuresnapshot) {
                  if (futuresnapshot.connectionState == ConnectionState.done) {
                    return FutureBuilder(
                        future: FirebaseFirestore.instance
                            .collection('users')
                            .doc(user?.uid)
                            .get(),
                        builder: (ctx, future1) {
                          if (future1.connectionState == ConnectionState.done) {
                            print(future1.data?['Donor']);
                            if (future1.data?['Donor']) {
                              return DonorMain();
                            } else {
                              return ReceiverHomeScreen();
                            }
                          }
                          if (future1.connectionState ==
                              ConnectionState.waiting) {
                            return SplashScreen();
                          }
                          return Container();
                        });
                  }
                  if (futuresnapshot.connectionState ==
                      ConnectionState.waiting) {
                    return SplashScreen();
                  }
                  return Container();
                },
              );
            }
            return SignIn();
          }),
      routes: {
        PastOrdersScreen.routeName: (ctx) => PastOrdersScreen(),
        ProfileScreen.routeName: (ctx) => ProfileScreen(),
        AboutUs.routeName: (ctx) => AboutUs(),
        AboutUs1.routeName: (ctx) => AboutUs1(),
        SplashScreen1.routeName: (ctx) => SplashScreen1(),
        SplashScreen.routeName: (ctx) => SplashScreen(),
        SignIn.routeName: (ctx) => SignIn(),
        AddOrder.routeName: (ctx) => AddOrder(),
        DonorMain.routeName: (ctx) => DonorMain(),
        TickPage.routeName: (ctx) => TickPage(),
        DonationDetailScreen.routeName: (ctx) => DonationDetailScreen(),
        ConfirmOrderScreen.routeName: (ctx) => ConfirmOrderScreen(),
        ReceiverHomeScreen.routeName: (ctx) => ReceiverHomeScreen(),
        FeedbackScreen.routeName: (ctx) => FeedbackScreen(),
        MyOrders.routeName: (ctx) => MyOrders(),
        Tabs.routeName: (ctx) => Tabs(),
        PastOrderDetailScreen.routeName: (ctx) => PastOrderDetailScreen(),
        OngoingOrders.routeName: (ctx) => OngoingOrders(),
      },
    );
  }
}
