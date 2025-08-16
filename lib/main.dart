

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:googleapis_auth/auth_io.dart';
import 'package:http/http.dart' as http;

import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:kromi/ListeModel.dart';
import 'package:kromi/Splash.dart';
import 'package:kromi/addModel.dart';
import 'package:kromi/add_item_paket.dart';
import 'package:kromi/add_items.dart';

import 'package:page_transition/page_transition.dart';

import 'remove/lila.dart';
import 'remove/pempe.dart';
import 'remove/prenses.dart';
import 'firebase_options.dart';

Future<void> main() async {


 WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);



final messaging = FirebaseMessaging.instance; // لجلب  التوكن الخاص بلجهاز المثبت عليه التطبيق
messaging.getToken().then((value){print("======="+value!);});
  final settings = await messaging.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

await FirebaseMessaging.instance.subscribeToTopic('mmj');

  runApp( MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: const MyHomePage(),
      theme: ThemeData(useMaterial3: true),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage();

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage>   with TickerProviderStateMixin{

  late List<Map<String,String>> number=[] ;

  late TabController tc;
bool show =false;
   int indexPages = 1;

  GlobalKey<CurvedNavigationBarState> _bottomNavigationKey1 = GlobalKey();

 GlobalKey<CurvedNavigationBarState> _bottomNavigationKey4 = GlobalKey();
List<dataUser> usersdate = [];
List<dataUser> paketdate = [];
List<dataUser> Kumasdate = [];
@override
  void initState() {
   tc = TabController(initialIndex: indexPages, length: 3, vsync: this);

   
usersdate.clear();
paketdate.clear();
Kumasdate.clear();


getdata('paket',paketdate);
getdata('Models',usersdate);

getdata('Kumaş',Kumasdate);


FirebaseMessaging.onMessage.listen((event) { 
if (event.notification != null) {
if(event.notification!.title=="dikkat"){

NotificationshowDialog(
event.notification!.title!,
event.notification!.body!);
}}});
    super.initState();
  }

Future NotificationshowDialog(String title , String body)=>

 showDialog( context: context,
     
barrierColor: Colors.transparent,
builder: (BuildContext context) {
 Timer(Duration(seconds: 2), () { 
Navigator.pop(context);});

return Dialog(

          alignment: Alignment.topCenter,
          elevation: 10,
backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(25)),
          ),
          child: Container(
height: 60,
width: MediaQuery.of(context).size.width *0.75,
decoration: BoxDecoration(
  color: Colors.white,
  border: Border.all(color: Colors.blue),
  borderRadius: BorderRadius.all(Radius.circular(25))),
child: Column(children: [
Text(title, style: TextStyle(fontSize: 15 ),),
Text(body, style: TextStyle(fontSize: 15),),


]),
      ) );
},);


bool showchoice = false;


  bottombar() {
      return CurvedNavigationBar(

        index: indexPages,
        animationDuration: Duration(seconds: 1),
        backgroundColor: Colors.purple.withOpacity(0.4),
        key: _bottomNavigationKey1,
        items: <Widget>[
           Text("Paket"),   
               Text("Stok"),
 
    Text("Kumaş",style: TextStyle(fontSize: 15)),
     
        ],
        letIndexChange: (index) {
          ChangeIndex(index);
          return true;
        },
        onTap: (index) {
          ChangeIndex(index);
        },
      );
  
  }



  void ChangeIndex(int index) {
    setState(() {
      indexPages = index;
      tc.index = index;

    });
  }





  @override
  Widget build(BuildContext context) {
     
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.woman),
        onPressed: () {

   showModalBottomSheet<void>(

 
   context: context,
   
            isScrollControlled: true,     
            constraints:
             BoxConstraints.expand(
              height: MediaQuery.of(context).size.height * 0.85,),
            backgroundColor: Colors.transparent,
  
                builder: (BuildContext context) {

                  return 
                  
                  
                  indexPages==1? additems("Models")  :indexPages==0?  additems("paket"):additems("Kumaş");}
                  
                  
                  ).then((value)  {
      indexPages==1? getdata("Models", usersdate)  :indexPages==0?  getdata("paket", paketdate):getdata("Kumaş", Kumasdate);

                    
                  });
      },),
       bottomNavigationBar: bottombar(),
      body:
      show?
      TabBarView(
                        controller: tc,
                key: _bottomNavigationKey4,
        children: [

 gradi("paket", paketdate)  ,
 gradi("Models",usersdate),
 gradi("Kumaş", Kumasdate),


        ],
      ):SwappingImagesAnimation(),

      );
    
  }

    getdata(String model , List<dataUser> mylist , ){
FirebaseFirestore.instance.collection(model).get().then((value) {

  setState(() {
    mylist.clear();
  });
value.docs.forEach((element) { 

  setState(() {

    mylist.add(dataUser(image_url: element['image_url'], 
    name: element['name'],
    id: element.id
    ));
});});}).then((value) => 
Timer(Duration(seconds: 3), () { 
  setState(() {
    show=true;
  });
})
);



   }


 Widget gradi(String model , List<dataUser> mylist , ){

return


RefreshIndicator(onRefresh: () => getdata(model, mylist),
          child: Center(
            child:GridView.builder(
              padding: EdgeInsets.only(top: 50),
                  itemCount: mylist.length,
                  itemBuilder: (context, index) => 
                           Center(
                             child: Card(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(20),
                                      bottomRight: Radius.circular(20))),
                              shadowColor: Colors.purple.withOpacity(0.4),
                              elevation: 20,
                              child: GestureDetector(
                                onLongPress: (){
   showModalBottomSheet<void>(

 
   context: context,
   
            isScrollControlled: true,     
            constraints:
             BoxConstraints.expand(
              height: MediaQuery.of(context).size.height * 0.85,),
            backgroundColor: Colors.transparent,
  
                builder: (BuildContext context) {

                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

Container(
  
  decoration: BoxDecoration(
color: Colors.purple,

                        /*           borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(20),
                                      bottomRight: Radius.circular(20)) */),
                             


  
  
  child: Text("Bu öğeyi silmekte emin misin?" ,style: TextStyle(color: Colors.white),)),
Row(
    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
  children: [
    
    Container(
       decoration: BoxDecoration(

gradient: LinearGradient(colors: [Colors.white,Colors.green]),
                                  borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(20),
                                      bottomRight: Radius.circular(20))),
      child: IconButton(
        
        
        icon:Icon( Icons.check,  color: Colors.black),onPressed: (){
    
    FirebaseFirestore.instance.collection(model).doc(mylist[index].id).delete();
    
    getdata(model,mylist);
    Navigator.pop(context);
      },),
    ),Container(       decoration: BoxDecoration(

gradient: LinearGradient(colors: [Colors.white,Colors.red]),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(20),
                                      bottomRight: Radius.circular(20))),
      child: IconButton(icon:Icon( Icons.close,color: Colors.black,),onPressed: (){
    Navigator.pop(context);
    
      },),
    )],
  )
                  ],);});
     


 



                                },
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      PageTransition(
                                        ctx: context,
                                        duration: Duration(seconds: 1),
                                        child:addModel(mylist[index].name,model) ,
                           
                                        reverseDuration: Duration(seconds: 2),
                                         type: PageTransitionType.theme,
                               
                                      ));
                                },
                                child: Stack(
                                  children: [
                                 mylist[index].image_url==""?
Image.asset("assets/5883957938727537191.jpg"):

                                    Image.network(
                                     mylist[index].image_url,
                                       width: double.infinity,
                                      alignment: Alignment.topCenter,
                                      fit: BoxFit.cover, ),
                                   
                                    GridTile(
                                        child: Align(
                                            alignment: Alignment(-1, 1),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                gradient: SweepGradient(colors: [Colors.purple,Colors.black]),
                                                color: Colors.white,
                                               // borderRadius: BorderRadius.all(Radius.circular(10))
                                                
                                                ),
                                             
                                              child: Text(mylist[index].name.toUpperCase(),
                                                  style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 20)),
                                            )),
                                        ), 
                                  ],
                                ),
                                             ),
                                             ),
                           ),
                  scrollDirection: Axis.vertical,
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    mainAxisExtent: 200,
                    maxCrossAxisExtent: 185,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                  ))
            
          
            ),
        );






}





}
class dataUser {
String image_url ; 
String name ; 
String id;



  dataUser({required this.image_url , required this.name,required this.id});
  }









 /* const String _scopes = 'https://www.googleapis.com/auth/firebase.messaging';


 
    try {
      // Load the service account JSON file
      final serviceAccountJson = await rootBundle.loadString('assets/kromi-48616-firebase-adminsdk-dym9j-7abb1540f1.json');

      // Parse the service account credentials
      final credentials = ServiceAccountCredentials.fromJson(serviceAccountJson);

      // Obtain an authenticated client with the required scope
      final client = http.Client();
      final accessCredentials = await obtainAccessCredentialsViaServiceAccount(
        credentials,
        [_scopes],
        client,
      );

      // Return the access token
      print(accessCredentials.accessToken.data);
    } catch (e) {
      print('Error getting access token: $e');
      return null;
    }

 */
/* FadeInImage(
                                  alignment: Alignment.topCenter,
                                  //height: 150,
                                  width: double.infinity,
                                  placeholder: AssetImage('assets/white.png'),
                                  image:
                             
                             AssetImage(image[index]),
                                  fit: BoxFit.cover,
                                ), */