import 'dart:async';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';

import 'package:googleapis_auth/auth_io.dart';
import 'package:http/http.dart' as http;
import 'package:kromi/add_yas.dart';


class ListeModel extends StatefulWidget {
  String parent_name;
 String name ; 
 String urlimage; 
   ListeModel(this.parent_name,this.name , this.urlimage);

  @override
  State<ListeModel> createState() => _ListeModel();
}

class _ListeModel extends State<ListeModel> {
  late List<Map<String,String>> number=[] ;
     List<Map<String,Color>> color=[] ;
  bool show = false;
    var accessToken = '';

bool yellow_number= false;


/* @override
  void dispose() {

c1.dispose();
    super.dispose();
  } */
late Timer y ;
late Timer y1 ;
late Timer y2 ;
@override
  void dispose() {
    y.cancel();
    y1.cancel();
       y2.cancel();
    // TODO: implement dispose
    super.dispose();
  }
@override
  void initState() {





FirebaseMessaging.onMessage.listen((event) { 
//print(event.notification!.title.toString() +"  "+ event.notification!.body.toString());
getdata(widget.name );
 if (event.notification != null) {
if(event.notification!.title=="dikkat"){


NotificationshowDialog(
event.notification!.title!,
event.notification!.body!);
}

 }

});

/*   FirebaseDatabase.instance
                  . // عملنا اوبجكت جديد
                  ref()
                  . // وحطيناه بلرفرينسس يلي عنا بلفاير بيز
                  child('kromi').set({
                    "3yaş":"0",
                    "4yaş":"0",
                      "5yaş":"0",
                        "6yaş":"0",
                          "7yaş":"0", 
                           "8yaş":"0",
                             "9yaş":"0",
                               "10yaş":"0",
                  
                  });
 */





                  
getdata(widget.name ).whenComplete(() {
 // generateAccessTokeninapp();
//var y   = number;
setState(() {
  show = true;
});

});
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
      await launchUrl(Uri.parse(   event.notification!.body!));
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
  
 TextEditingController c1 = TextEditingController();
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


                  return add_yas(widget.parent_name,widget.name);


                  });
      },),
body: SingleChildScrollView(
  child:   Container(
    
    decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.purple.shade200,Colors.white])),
  child: Column(
    mainAxisAlignment: MainAxisAlignment.start,
  
    children: [
  
  Container(
      height: MediaQuery.of(context).size.height *0.4,
    
    child:Image.network(widget.urlimage,width: double.infinity,alignment: Alignment.topCenter,fit: BoxFit.cover,)
                                 
                                ),
 Container(
  
            height: MediaQuery.of(context).size.height *0.6,
            child: ListView.builder(
                  itemCount: number.length,
              itemExtent: 55,
              padding: EdgeInsets.all(0),
  
                 itemBuilder: (context, index) {
                   return
              show? Container(
          //  height: 20,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                   crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(  
                      height: 30,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                                Container(   

                                 //   height: 20,
                                  width: 50,
                                  child: Card(shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.only(

                                              topRight: Radius.circular(20),
                                              bottomRight: Radius.circular(20))),
                                      shadowColor: Colors.purple.withOpacity(0.4),
                                      elevation: 20,
                                
                                    child: IconButton( padding: EdgeInsets.zero,icon:  const Icon(Icons.exposure_minus_1),onPressed: () async{
                                                              
                                                           int new_value = int.parse (number[index].entries.first.value) - 1; 
                                                            
                                                            FirebaseDatabase.instance
                                    . // عملنا اوبجكت جديد
                                    ref(widget.parent_name)
                                    . // وحطيناه بلرفرينسس يلي عنا بلفاير بيز
                                    child(widget.name).update({number[index].entries.first.key:new_value.toString()}).whenComplete(()=>getdata(widget.name )).then((value) => {
                                      
                                    });
            setState(() {
                     
                          
                                    color[index][number[index].entries.first.key] =Colors.amber;
                            });  

                                        y =                           
                          Timer.periodic(Duration(seconds: 2), (timer) { 

                            setState(() {
                              color[index][number[index].entries.first.key] =Colors.black;
                            });
                          });        
                                

                     
                                  
                                  
                                  
                                       accessToken = (await generateAccessToken())!;
                                                        if (accessToken != null) {
                                                                await sendAndRetrieveMessage(accessToken,number[index].entries.first.key,new_value == 0?"dikkat":"update");
                                                        
                                                        
                                                        
                                                        } else {
                                                                print('Failed to generate access token. Notification not sent.');
                                                        }
                                                       
                                    
                                                            },),
                                  ),
                                ),
                           
                           Row(
                            children: [
                      Text( number[index].entries.first.key,style: TextStyle(fontSize: 20,),),
                           Icon(Icons.arrow_right_alt_outlined),
                                 Text(number[index].entries.first.value == "0"? "0 Yok": number[index].entries.first.value+" Adet"
                    ,style: TextStyle(fontSize: 20,color:int.parse(number[index].entries.first.value)<1 ?
                    Colors.red: color[index][number[index].entries.first.key])),
                    
                    
                           ],),
                           
                          
                      
                           
                          Container(    width: 50,
                            child: Card(
                              color: Colors.purple.shade100,
                              shape: RoundedRectangleBorder(

                                          borderRadius: BorderRadius.only(

                                              topLeft: Radius.circular(20),
                                              bottomLeft: Radius.circular(20))),
                                      shadowColor: const Color.fromARGB(255, 87, 4, 102).withOpacity(0.4),
                                      elevation: 20,
                                
                                  
                              child: IconButton(padding: EdgeInsets.zero,icon:  const Icon(Icons.plus_one),onPressed: () async{
                                
                                                     int new_value = int.parse (number[index].entries.first.value) + 1; 
                              
                              FirebaseDatabase.instance
                                    . // عملنا اوبجكت جديد
                                    ref(widget.parent_name)
                                    . // وحطيناه بلرفرينسس يلي عنا بلفاير بيز
                                    child(widget.name).update({number[index].entries.first.key:new_value.toString()}).whenComplete(()=>getdata(widget.name ));
                                             setState(() {
                     
                          
                                    color[index][number[index].entries.first.key] =Colors.blueAccent;
                            });  

                                        y1 =                           
                          Timer.periodic(Duration(seconds: 2), (timer) { 

                            setState(() {
                              color[index][number[index].entries.first.key] =Colors.black;
                            });
                          });        
                                

                               accessToken = (await generateAccessToken())!;
                                                  if (accessToken != null) {
                                  await sendAndRetrieveMessage(accessToken,number[index].entries.first.key,new_value == 0?"dikkat":"update");
                                                  } else {
                                  print('Failed to generate access token. Notification not sent.');
                                                  }
                                    
                              },),
                            ),
                          ),
                        ],
                      ),
                    ),
  Container(
  
    height: 20,
    child:   Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisAlignment: MainAxisAlignment.center,  
    children: [
    
    Container(
    margin: EdgeInsets.only(top: 0),
    
      width: 40,
    height: 20,
    
      child: Container(
    //margin: EdgeInsets.only(top: 5,bottom: 5,right: 30,left: 30),
        decoration: BoxDecoration(
         // border: Border.all(width: 1,),
          borderRadius: BorderRadius.all(Radius.circular(50),),color: Colors.transparent),
        child: TextField(controller:c1 ,  style: TextStyle(fontSize: 15),textAlign: TextAlign.center),)),
    IconButton(
      padding: EdgeInsets.only(bottom: 2),
       //     alignment: Alignment.topCenter,
      onPressed: ()async{

if(c1.text==""){

NotificationshowDialog("Lütfen","bir sayı girin");
}
else{

              FirebaseDatabase.instance
                                . // عملنا اوبجكت جديد
                                ref(widget.parent_name)
                                . // وحطيناه بلرفرينسس يلي عنا بلفاير بيز
                                child(widget.name).update({number[index].entries.first.key:c1 .text .toString()}).whenComplete(()=>getdata(widget.name));
                                                 setState(() {
                     
                          
                                    color[index][number[index].entries.first.key] =Colors.blueAccent;
                            });  

                                        y2 =                           
                          Timer.periodic(Duration(seconds: 2), (timer) { 

                            setState(() {
                              color[index][number[index].entries.first.key] =Colors.black;
                            });
                          });        
                               

                                   accessToken = (await generateAccessToken())!;
                      if (accessToken != null) {
                              await sendAndRetrieveMessage(accessToken,number[index].entries.first.key,c1 .text == "0"?"dikkat":"update");
                      } else {
                              print('Failed to generate access token. Notification not sent.');
                      }
    
}
    }, icon: Icon(Icons.data_saver_on))
    
    ],),
  )
  ,
  SizedBox(height: 4,),
  Container(height: 1,color: Colors.black,)
                  ],
                ),
                
                
                  ):CircularProgressIndicator();
              
              
                 },
                ),
          ),
    ],
  ),
  
  
  ),
),



    );
  }


  Future getdata(String name ) async {

try {
  var ref = FirebaseDatabase.instance.ref(widget.parent_name).child(name);

  DatabaseEvent event = await ref.once();
  if (event.snapshot.value != null) {
    print('Data: ${event.snapshot.value}');
    var data = event.snapshot.value as Map<Object?, Object?>;
    setState(() {
      number.clear();

      // Convert and add each entry
      data.forEach((key, value) {
        number.add({key.toString(): value.toString()});
      });

number.forEach((ele) { 
ele.forEach((key, value) {
  setState(() {
    color.add({key.toString():Colors.black});
  });
  

});

});


      // Safely sort the number list by the numeric part of the key
      number.sort((a, b) {
        String keyA = a.keys.first;
        String keyB = b.keys.first;

        // Extract numeric parts safely
        int extractNumber(String s) {
          final match = RegExp(r'\d+').firstMatch(s);
          return match != null ? int.parse(match.group(0)!) : 0;
        }

        int numA = extractNumber(keyA);
        int numB = extractNumber(keyB);

        return numA.compareTo(numB);
      });

      print(number);
    });
  } else {
    print('No data found at this reference');
  }
} catch (e) {
  print('Error fetching data: $e');
}




 }
 final String serverToken = 'dZpJmtL6T8OVh_tZ96jpSY:APA91bHnfamrdJQfQoAdIta5DOHZc5H00OSlKv99_GHAJufXCiDFTQSAd5kAEA3zsU3fbvFQKr3gG09BskXkPSIfaRo_HfQWy-uru7wfCsg65Msrxzjaz3Q';
sendAndRetrieveMessage(String accessToken  , String k ,String titleNoti) async {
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
              "body":" bitti ${widget.parent_name} ${widget.name}  $k",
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



