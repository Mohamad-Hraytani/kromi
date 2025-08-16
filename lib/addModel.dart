

import 'dart:async';
import 'dart:convert';
import 'dart:core';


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
import 'package:kromi/add_item_paket.dart';
import 'package:kromi/add_items.dart';

import 'package:page_transition/page_transition.dart';


class addModel extends StatefulWidget {
  String model_add;
  String parent_who_add;
 addModel(this.model_add,this.parent_who_add);

  @override
  State<addModel> createState() => _addModelState();
}

class _addModelState extends State<addModel>   with TickerProviderStateMixin{

Map number={} ;

   var accessToken = '';
List<dataUser> usersdate = [];
 TextEditingController c1 = TextEditingController();
@override
  void initState() {

   
usersdate.clear();
number.clear;
 getdata().then((value) => {
FirebaseFirestore.instance.collection(widget.model_add).get().then((value) {
 
value.docs.forEach((element) { 
  setState(() {
    usersdate.add(dataUser(image_url: element['image_url'], 
    name: element['name'],
    id: element.id));
});});
})


 });


FirebaseMessaging.onMessage.listen((event) { 
if (event.notification != null) {
if(event.notification!.title=="dikkat"){

NotificationshowDialog(
event.notification!.title!,
event.notification!.body!);
}}});
/* FirebaseMessaging.onMessage.listen((event) { 

print(event.notification?.title.toString());
//getdata();



}); */
/* 
  FirebaseDatabase.instance
                  . // عملنا اوبجكت جديد
                  ref()
                  . // وحطيناه بلرفرينسس يلي عنا بلفاير بيز
                  child('lila').set({
                    "3yaş":"0",
                    "4yaş":"0",
                      "5yaş":"0",
                        "6yaş":"0",
                          "7yaş":"0", 
                           "8yaş":"0",
                             "9yaş":"0",
                               "10yaş":"0",
                  
                  }); */
 



            

    super.initState();
  }

Future NotificationshowDialog(String title , String body)=>

 showDialog( context: context,
     
barrierColor: Colors.transparent,
builder: (BuildContext context) {
 Timer(Duration(seconds: 5), () { 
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
/* GestureDetector(
      onTap: () async{
 if (await canLaunchUrl(Uri.parse( event.notification!.body!))) {
      await launchUrl(Uri.parse(  event.notification!.body!));
    } else {
      throw 'Could not launch $event.notification!.body!';
    }
      },
      child: Text(
        event.notification!.body!,
        style: TextStyle(
          color: Colors.blue,
          decoration: TextDecoration.underline,
        ),
      ),
    ) */

]),
      ) );
},);



  @override
  Widget build(BuildContext context) {
    String defult_image="https://www.google.com/imgres?imgurl=https://delfinikids.com/wp-content/uploads/2025/03/delfini-logo-banner.png&tbnid=2fIWnEhHpOEiyM&vet=1&imgrefurl=https://delfinikids.com/&docid=F0yXmrVBjny66M&w=540&h=800&itg=1&hl=ar-SA&source=sh/x/im/m1/4&kgs=ef0814ab8fd67c4e";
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


                  return widget.parent_who_add =="Models"
                  ? additems(widget.model_add): add_item_paket(widget.model_add);}).then((value) {

                    getdata().then((value) => 
FirebaseFirestore.instance.collection(widget.model_add).get().then((value) {
          setState(() {
            usersdate.clear();
          });
      value.docs.forEach((element) { 
        setState(() {
          usersdate.add(dataUser(image_url: element['image_url'], 
          name: element['name'],
          id: element.id
          ),
          );
      });});})





);
                  });
      },),
     
      body:
RefreshIndicator(onRefresh: () => 
getdata().then((value) => 
FirebaseFirestore.instance.collection(widget.model_add).get().then((value) {
          setState(() {
            usersdate.clear();
          });
      value.docs.forEach((element) { 
        setState(() {
          usersdate.add(dataUser(image_url: element['image_url'], 
          name: element['name'],
          id: element.id
          ),
          );
      });});})





)
,
          child:usersdate.isEmpty? Container():Center(
            child:GridView.builder(
              padding: EdgeInsets.only(top: 50),
                  itemCount: usersdate.length,
                  itemBuilder: (context, index) => 
                           GestureDetector(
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
                               
                               FirebaseFirestore.instance.collection(widget.model_add).doc(usersdate[index].id).delete();
                               
                              FirebaseFirestore.instance.collection(widget.model_add).get().then((value) {
                                     setState(() {
                                       usersdate.clear();
                                     });
                                 value.docs.forEach((element) { 
                                   setState(() {
                                     usersdate.add(dataUser(image_url: element['image_url'], 
                                     name: element['name'],
                                     id: element.id
                                     ),
                                     );
                                 });});});
                           
                           FirebaseDatabase.instance.ref(widget.model_add).child(usersdate[index].name).remove();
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
                                  onTap:number[usersdate[index].name] is Map? () {
                                    
                                    Navigator.push(
                                        context,
                                        PageTransition(
                                          ctx: context,
                                        //  duration: Duration(seconds: 1),
                                          child:ListeModel(widget.model_add,usersdate[index].name, usersdate[index].image_url) ,
                             
                                      //    reverseDuration: Duration(seconds: 2),
                                           type: PageTransitionType.theme,
                                 
                                        ));
                                  }:null,
                            
                             child: Center(
                               child: Card(
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.only(
                                        bottomLeft: Radius.circular(20),
                                        bottomRight: Radius.circular(20))),
                                shadowColor: Colors.purple.withOpacity(0.4),
                                elevation: 20,
                                child: Column(
                                             
                                  children: [
                                    SizedBox(
                                      height: 185,
                                      child: Stack(
                                                                    
                                        children: [
                                                                  usersdate[index].image_url==""?
Image.asset("assets/5883957938727537191.jpg"):

                                    Image.network(
                                     usersdate[index].image_url,
                                          
                                                                    
                                            width: double.infinity,
                                            alignment: Alignment.topCenter,
                                            fit: BoxFit.cover,),
                                         
                                          GridTile(
                                              child: Align(
                                                  alignment: Alignment(-1, 1),
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      gradient: SweepGradient(colors: [Colors.purple,Colors.black]),
                                                      color: Colors.white,
                                                     // borderRadius: BorderRadius.all(Radius.circular(10))
                                                      
                                                      ),
                                                   
                                                    child: Text(usersdate[index].name.toUpperCase(),
                                                        style: TextStyle(
                                                            color: Colors.white,
                                                            fontSize: 20)),
                                                  )),
                                              ),
                                                           
                                        ],
                                      ),
                                    ),
                                                     number[usersdate[index].name] is Map?
                                            
                                            Container():
                                 /*            
                                            GridTile(
                                            child: Align(
                                                alignment: Alignment(1, 1),
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    gradient: SweepGradient(colors: [Colors.white,Colors.white]),
                                                    color: Colors.white,
                                                   // borderRadius: BorderRadius.all(Radius.circular(10))
                                                    
                                                    ),
                                                 
                                                  child:
                                                  
                                        
                                                   Text(number[usersdate[index].name],
                                                      style: TextStyle(
                                                          color: Color.fromARGB(255, 39, 7, 7),
                                                          fontSize: 20)),
                                                )),
                                            ),   */
                           
                           Container(
                           
                             child:   Column(
                                 mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                               mainAxisAlignment: MainAxisAlignment.start,
                               children: [
                                   Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                            Container(
                                  height: 41,
                                  width: 50,
                                  child: Card(
                                          shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                              bottomLeft: Radius.circular(20),
                                              bottomRight: Radius.circular(20))),
                                      shadowColor: Colors.purple.withOpacity(0.4),
                                      elevation: 10,
                                    child: IconButton(padding: EdgeInsets.zero, color: Colors.deepPurple,icon:  const Icon(Icons.exposure_minus_1),onPressed: () async{
                                                          
                                                                 int new_value = int.parse ((number[usersdate[index].name])) - 1; 
                                                                  
                                                                  FirebaseDatabase.instance
                                          . // عملنا اوبجكت جديد
                                          ref(widget.model_add)
                                                                      .update({usersdate[index].name:new_value.toString()}).whenComplete(()=>getdata( ));
                                                                      
                                        
                                           
                                        
                                        
                                        
                                             accessToken = (await generateAccessToken())!;
                                                              if (accessToken != null) {
                                                                      await sendAndRetrieveMessage(accessToken,usersdate[index].name, new_value == 0?"dikkat":"update");
                                                              } else {
                                                                      print('Failed to generate access token. Notification not sent.');
                                                              }
                                                             
                                          
                                                                  },),
                                        ),
                                      ),
                                 
                                    Text(number[usersdate[index].name] == "0"? "0 Yok": number[usersdate[index].name] + top_or_paket()   
                                                   ,style: TextStyle(fontSize:int.parse(number[usersdate[index].name])<100?15: 13,color:int.parse(number[usersdate[index].name])<1 ?
                                                   Colors.red:Colors.black)),
                                 
                                
                              
                                 
                                Container(
                                  height: 41,
                                  width: 50,
                                  child: Card(
                                          shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(
                                              bottomLeft: Radius.circular(20),
                                              bottomRight: Radius.circular(20))),
                                      shadowColor: Colors.purple.withOpacity(0.4),
                                      elevation: 10,
                                    child: IconButton(padding: EdgeInsets.zero, color: Colors.deepPurple,icon:  const Icon(Icons.plus_one),onPressed: () async{
                                      
                                                    int new_value = int.parse ((number[usersdate[index].name])) + 1;
                                    
                                    FirebaseDatabase.instance
                                          . // عملنا اوبجكت جديد
                                          ref(widget.model_add)
                                       .update({usersdate[index].name:new_value.toString()}).whenComplete(()=>getdata( ));
                                        
                                     accessToken = (await generateAccessToken())!;
                                                        if (accessToken != null) {
                                        await sendAndRetrieveMessage(accessToken,usersdate[index].name,new_value == 0?"dikkat":"update");
                                                        } else {
                                        print('Failed to generate access token. Notification not sent.');
                                                        }
                                          
                                    },),
                                  ),
                                ),
                                ],
                              ),
                             Container(
                             
                               height: 10,
                               child:   Row(
                                 mainAxisSize: MainAxisSize.min,
                                 crossAxisAlignment: CrossAxisAlignment.start,
                               mainAxisAlignment: MainAxisAlignment.center,  
                               children: [
                               
                               Container(
                               padding: EdgeInsets.only(top: 6),
                           
                                 width: 50,
                              // height: 40,
                               
                                 child: Container(
                               //margin: EdgeInsets.only(top: 5,bottom: 5,right: 30,left: 30),
                                 decoration: BoxDecoration(
                                  // border: Border.all(width: 1,),
                                   borderRadius: BorderRadius.all(Radius.circular(50),),color: Colors.transparent),
                                 child: TextField(controller:c1 ,  style: TextStyle(fontSize: 15),textAlign: TextAlign.center),)),
                               IconButton(
                                 
                                 padding: EdgeInsets.zero,
                                //     alignment: Alignment.topCenter,
                                 onPressed: ()async{
                           
                           if(c1.text==""){
                           
                           NotificationshowDialog("Lütfen","bir sayı girin");
                           }
                           else{
                           
                                       FirebaseDatabase.instance
                                . // عملنا اوبجكت جديد
                                ref(widget.model_add)
                                .update({usersdate[index].name:c1 .text .toString()}).whenComplete(()=>getdata());
                                         
                           
                                   accessToken = (await generateAccessToken())!;
                                               if (accessToken != null) {
                                await sendAndRetrieveMessage(accessToken,usersdate[index].name,c1 .text == "0"?"dikkat":"update");
                                               } else {
                                print('Failed to generate access token. Notification not sent.');
                                               }
                               
                           }
                               }, icon: Icon(Icons.data_saver_on,color: Colors.deepPurpleAccent.shade700))
                               
                               ],),
                             )
                           
                           
                           
                           
                               ],
                             ),
                           ),
                           
                           
                           
                           
                           
                           
                                  ],
                                ),
                                               ),
                             ),
                           ),
                  scrollDirection: Axis.vertical,
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                    mainAxisExtent:widget.parent_who_add=="Models"?198 :260,
                    maxCrossAxisExtent: 200,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 1,
                  ))
            
          
            ),
        ),





  

      );
    
  }
String top_or_paket(){
if(widget.parent_who_add=="paket")
return "Paket";
else return"Top";

}
Future getdata( ) async {

try {

                // Reference to the `jjj` node
                var ref = FirebaseDatabase.instance.ref(widget.model_add);
            
                // Fetch data
                DatabaseEvent event = await ref.once();
                if (event.snapshot.value != null) {
                  print('Data: ${event.snapshot.value}');
                  var data = event.snapshot.value as Map<Object?, Object?>;
                
                     setState(() {
                      number.clear();
                       number.addAll(data);
                     });  
      

                } else {
                  print('No data found at this reference');
                }
              } catch (e) {
                print('Error fetching data: $e');
              }



 }
 final String serverToken = 'dZpJmtL6T8OVh_tZ96jpSY:APA91bHnfamrdJQfQoAdIta5DOHZc5H00OSlKv99_GHAJufXCiDFTQSAd5kAEA3zsU3fbvFQKr3gG09BskXkPSIfaRo_HfQWy-uru7wfCsg65Msrxzjaz3Q';
sendAndRetrieveMessage(String accessToken  , String k , String titleNoti) async {
 try {
    final response = await http.post(
      Uri.parse('https://fcm.googleapis.com/v1/projects/kromi-48616/messages:send'),
      headers: <String, String>{
        'Content-Type': 'application/json',
        'Authorization':'Bearer $accessToken', // Use a valid Bearer token
      },
      body:titleNoti =="dikkat"? jsonEncode(
        <String, dynamic>{
          "message": {
            "topic": "mmj",
            
            "notification": {
              "title": titleNoti ,
              "body":" bitti ${widget.model_add}  $k",
            },

            "data": {
              "story_id": "story_1235",
            }
           /*  "data": {
              "story_id": "story_1235"
            } */
          }
        },
      ):jsonEncode(
        <String, dynamic>{
          "message": {
            "topic": "mmj",

            "data": {
              "story_id": "story_1235",
            }
           /*  "data": {
              "story_id": "story_1235"
            } */
          }
        },
      ),
    );

    if (response.statusCode == 200) {
      print('Notification sent successfully: ${response.body}');
    } else {
      print('Failed to send notification. Status: ${response.statusCode}');
      print('Error: ${response.body}');
    }
  } catch (e) {
    print('Error occurred while sending notification: $e');
  }


}



Future<String?> generateAccessToken() async {
  try {
    // تحميل بيانات حساب الخدمة
    final serviceAccount = await loadServiceAccountJson();

    // إنشاء بيانات اعتماد
    final accountCredentials = ServiceAccountCredentials.fromJson(serviceAccount);

    // نطاق الوصول المطلوب
    const scopes = ['https://www.googleapis.com/auth/firebase.messaging'];

    // إنشاء العميل المؤقت
    final client = http.Client();

    // توليد Access Token
    final authClient = await clientViaServiceAccount(accountCredentials, scopes);

    // إغلاق العميل المؤقت
    client.close();

    // الحصول على الرمز
    return authClient.credentials.accessToken.data;
  } catch (e) {
    print('Error generating access token: $e');
    return null;
  }
}



Future<Map<String, dynamic>> loadServiceAccountJson() async {
  final jsonString = await rootBundle.loadString('assets/kromi-48616-firebase-adminsdk-dym9j-7abb1540f1.json');
  return jsonDecode(jsonString);
}
 } 
class dataUser {
String image_url ; 
String name ; 
String id;


  dataUser({required this.image_url , required this.name ,required this.id});
  }