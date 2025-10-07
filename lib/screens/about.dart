import 'package:Bhojan/screens/receiver_home_screen.dart';
import 'package:flutter/material.dart';

//import './donor_main.dart';
//import './add_order.dart';

class AboutUs extends StatelessWidget {
  static const routeName = '/about-us';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
            onPressed: () {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) => ReceiverHomeScreen(),
              //   ),
              // );
              Navigator.of(context)
                  .popAndPushNamed(ReceiverHomeScreen.routeName);
            }),
        title: Text(
          'About Food Share',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomCenter,
              colors: [Colors.lightGreen, Colors.white]),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("image/Food Share-logo.jpg"),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(left: 20, top: 20, right: 20),
                child: Text(
                  'We ',
                  style: TextStyle(
                      fontSize: 40,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w600),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 20, bottom: 20, right: 20),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(left: 20, right: 20),
                child: Text(
                    '                 at Food Share are aimed to provide a help to society in a way which is beneficiary for everyone. This app is a platform that works to connect the avaliable donors to recpients who can provide the needy.',
                    style: TextStyle(
                        fontSize: 17,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w600)),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(left: 20, right: 20),
                child: Text(
                    '     " Something that sustains you, supports you by giving you help, strength, or encouragement."',
                    style: TextStyle(
                        fontSize: 17,
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w600)),
              ),
              Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                    'We are team of friends, still pursuing education in our different fields. We are making this app out of our own interest. Hope you all love and support our efforts. '),
              ),
              Padding(
                  padding: EdgeInsets.only(top: 20, left: 20, right: 20),
                  child: Row(
                    children: <Widget>[
                      Icon(Icons.star, size: 15),
                      Text('Developers:'),
                    ],
                  )),
              Padding(
                  padding:
                      EdgeInsets.only(top: 5, bottom: 20, left: 20, right: 20),
                  child: Text('Akshay Patel, Jay Patel, Shrey Patel.',
                      // 'Om Patel, Nishith Patel',
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          fontStyle: FontStyle.italic)))
            ],
          ),
        ),
      ),
    );
  }
}
