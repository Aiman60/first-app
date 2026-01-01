import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});
  // def email
  final Uri emailUri = Uri(
  scheme: 'mailto',
  path: 'mohammed_elhabib_didi@outlook.sa',
  );
Future<void> _openEmail() async {
  if (await canLaunchUrl(emailUri)) {
    await launchUrl(emailUri);
  } else {
    throw Exception("لا يمكن فتح البريد الإلكتروني");
  }
}
  // def web
Future<void> _openWeb(String url) async {
  final Uri uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    throw Exception("لا يمكن فتح الرابط");
  }
}


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Scaffold(
        backgroundColor: Colors.blue,
        body:SafeArea(
          child:Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage("images/men.png"),
              ),
              //اسم
              Text(
                "ديدي محمد الحبيب",
                style: TextStyle(
                  fontFamily: 'Alexandria',
                  fontSize: 30,
                  color: Colors.white,
                  fontWeight: FontWeight.bold
                ),
              ),
              //مبرمج
              Text(
                "مبرمج ",
                style: TextStyle(
                  color: Colors.grey.shade100,
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                ),
              ),
              SizedBox(
                width: 200,
                height: 25,
                child: Divider(
                  color: Colors.blue[100],
                ),
              ),
              //ابميل
              Card(
                margin: EdgeInsets.all(15),
                child: InkWell(
                  onTap: _openEmail,
                  child: ListTile(
                    leading: Icon(
                      Icons.email_outlined,
                      color: Colors.blue,
                    ),
                    title: Text(
                      "mohammed_elhabib_didi@outlooksa"
                    ),
                  ),
                ),
              ),
              //githup
              Card(
                margin: EdgeInsets.all(15),
                child: InkWell(
                  onTap:() {
                    _openWeb("https://github.com/Aiman60");
                    },
                  child: ListTile(
                    leading: Image(
                      image: AssetImage("images/githup.png"),
                      height: 24,
                      color: Colors.blue,
                    ),
                    title: Text(
                      "Aiman60"
                    ),
                  ),
                ),
              ),
            

            ],
          ),
          ),
      ),
      );
  }
}
