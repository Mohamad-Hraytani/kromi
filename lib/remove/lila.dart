import 'dart:async';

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


class lila extends StatefulWidget {
  const lila({super.key});

  @override
  State<lila> createState() => _lilaState();
}

class _lilaState extends State<lila> {












  late List<Map<String,String>> number=[] ;
  bool show = false;
    var accessToken = '';

TextEditingController c1 = TextEditingController();


@override
  void dispose() {
    // TODO: implement dispose

c1.dispose();

    super.dispose();
  }


@override
  void initState() {





FirebaseMessaging.onMessage.listen((event) { 



//print(event.notification!.title.toString() +"  "+ event.notification!.body.toString());
getdata();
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





                  
 getdata().whenComplete(() {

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
  


/*  void generateAccessTokeninapp()async {

setState(() async {
  accessToken = (await generateAccessToken())!;


});

  } */

  @override
  Widget build(BuildContext context) {
    return Scaffold(
body: SingleChildScrollView(
  child:   Container(
    
    decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.purple.shade200,Colors.white])),
  child: Column(
    mainAxisAlignment: MainAxisAlignment.start,
  
    children: [
  
  Container(
      height: MediaQuery.of(context).size.height *0.4,
    
    child:       FadeInImage(
                                  alignment: Alignment.topCenter,
                                 // height: 150,
                                  width: 400,
                                  placeholder: AssetImage('assets/white.png'),
                                  image: AssetImage('assets/lila.jpg',),
                                  fit: BoxFit.cover,
                                ),),
  
  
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
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                                IconButton(icon:  const Icon(Icons.exposure_minus_1),onPressed: () async{
                            
                         int new_value = int.parse (number[index].entries.first.value) - 1; 
                          
                          FirebaseDatabase.instance
                                . // عملنا اوبجكت جديد
                                ref()
                                . // وحطيناه بلرفرينسس يلي عنا بلفاير بيز
                                child('lila').update({number[index].entries.first.key:new_value.toString()}).whenComplete(()=>getdata());
                              

   



                                   accessToken = (await generateAccessToken())!;
                      if (accessToken != null) {
                              await sendAndRetrieveMessage(accessToken,number[index].entries.first.key,new_value == 0?"dikkat":"update");
                      } else {
                              print('Failed to generate access token. Notification not sent.');
                      }
                     
                                
                          },),
                           
                           Row(
                            children: [
                      Text( number[index].entries.first.key,style: TextStyle(fontSize: 20,),),
                           Icon(Icons.arrow_right_alt_outlined),
                                 Text(number[index].entries.first.value == "0"? "0 Yok": number[index].entries.first.value+" Adet"
                    ,style: TextStyle(fontSize: 20,color:int.parse(number[index].entries.first.value)<1 ?
                    Colors.red:Colors.black)),
                    
                    
                           ],),
                           
                          
                      
                           
                          IconButton(icon:  const Icon(Icons.plus_one),onPressed: () async{
                            
                         int new_value = int.parse (number[index].entries.first.value) + 1; 
                          
                          FirebaseDatabase.instance
                                . // عملنا اوبجكت جديد
                                ref()
                                . // وحطيناه بلرفرينسس يلي عنا بلفاير بيز
                                child('lila').update({number[index].entries.first.key:new_value.toString()}).whenComplete(()=>getdata());
                                
                           accessToken = (await generateAccessToken())!;
                      if (accessToken != null) {
                              await sendAndRetrieveMessage(accessToken,number[index].entries.first.key,new_value == 0?"dikkat":"update");
                      } else {
                              print('Failed to generate access token. Notification not sent.');
                      }
                                
                          },),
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
                                ref()
                                . // وحطيناه بلرفرينسس يلي عنا بلفاير بيز
                                child('lila').update({number[index].entries.first.key:c1 .text .toString()}).whenComplete(()=>getdata());
                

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


  Future getdata() async {

try {

                // Reference to the `jjj` node
                var ref = FirebaseDatabase.instance.ref().child('lila');
            
                // Fetch data
                DatabaseEvent event = await ref.once();
                if (event.snapshot.value != null) {
                  print('Data: ${event.snapshot.value}');
                  var data = event.snapshot.value as Map<Object?, Object?>;
                  setState(() {
                    number.clear();
           data!.forEach((key, value) {
number.add({key.toString():value.toString()});

            });
         final mergedMap = number.reduce((value, element) => {...value, ...element});
 number.sort((a, b) {
    // Extract keys (only one key per map)
    String keyA = a.keys.first;
    String keyB = b.keys.first;

    // Extract numeric values from the keys
    int numA = int.parse(RegExp(r'\d+').firstMatch(keyA)!.group(0)!);
    int numB = int.parse(RegExp(r'\d+').firstMatch(keyB)!.group(0)!);

    // Compare the numeric values
    return numA.compareTo(numB);
  });
        print(number);
          
            });
                  
                   // Prints: {n1: 5}
                } else {
                  print('No data found at this reference');
                }
              } catch (e) {
                print('Error fetching data: $e');
              }



 }
 final String serverToken = 'dZpJmtL6T8OVh_tZ96jpSY:APA91bHnfamrdJQfQoAdIta5DOHZc5H00OSlKv99_GHAJufXCiDFTQSAd5kAEA3zsU3fbvFQKr3gG09BskXkPSIfaRo_HfQWy-uru7wfCsg65Msrxzjaz3Q';
sendAndRetrieveMessage(String accessToken  , String k ,String titleNoti) async {
/*   try {
  await http.post(
   Uri.parse('https://fcm.googleapis.com/v1/projects/kromi-48616/messages:send'),
     headers: <String, String>{
       'Content-Type': 'application/json',
       'Authorization': 'Bearer ya29.c.c0ASRK0Gak9Ntoc_8BMhX3sfL8eE7VU9blObXNkTpc3D0pVC5PAV6r171DXneX8pN3AdLQpyT3m9xGOaOvhZr-1nq50vjQU_Fu3cNgiDiD01WSrWwnkipLfTncUS_Z33MgAZCwEu1YVE0faKyAxw-Zv9Oz9B1bPJ3lq3BWcXj_oMmwI2WJmLBxe_7skN0htAH-iNzYM4CxLyufd3TKdOGRKBcxlrrcFnN2ANlYIWLsC-X9uhSJiznqlZ4NINNOXecCpg42j8SPvrrxEfEFEay3uq87vkvIuQzQ0isrx2i4DXsnVHoNqGKiYTLnrNfcAPwFL9i4cULwE8rcTG79Xbvzv0DpfnC3LzgCLc139x8VwH34VlsWc7T5SCclUAL387Ktl32bQXOgwv9uYlQklJwXgiUS_sSxYVWrVuBphYvmmf_i54IZc7kmvJ561gyIXWRcBUZBz9yUlagzrYu1yq5Fmjn3k1gZsz9tbJJ7y3z9iO44Ijx8gftz3fVWwz81JJQVddmvR045mZy6Fvr3-4gipQVn4Jfq7WQ437bs99F43IVxZzl9g2ylacqhtVQeb_wZ3kepcBrM9I0qh1sgoSeX3ZmsqvmbyOhsz_z5FlRVgZ96Rpb9828YWYxM0Y1pMQYFBBWn-M4vldbW7vtYxdgiFZq8W16v8rhZXe10rs5l632qySki3fJ3Z7ao-cW6fgc2d_eh-hzw_4qnOrYWg6ZnV3c9ss7OczRRUeZ9QyOBixoy-Rg20IO404Jf5VwqmlJ7V_Qt3aFXewrh9pe5tVseqgZZz5eBagk5mshihxtJ-1ZQ_Yhrbov-VqWa9njp2qBRus5oBM3p44xfUroRc3eq1Yzlm2VymyStVkBaIt0ov-ss0oa5olV33J7S5p_ryxlBvgbxWiMevyQcdBXRhi7m8m8Vl_zFVS-bU3FnxIb5R8QIXFc6_-BnzSFBkie2x29e0FIfFZ2t7oiQhUw8XixhUUrcaSVVJSfkpea-sXoMQXM6Yx57im2929',
     },
     body: jsonEncode(
     <String, dynamic>{

 "message": {
    "topic": "kromi",
    "notification": {
      "title": "Breaking News",
      "body": "New news story available."
    },
    "data": {
      "story_id": "story_1235"
    }
  }
     },






    ),
  );



  }
  catch (e) {
                print('Error fetching data: $e');
              }  */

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
            "topic": "kromi",
            
            "notification": {
              "title": titleNoti ,
              "body":" bitti lila  $k",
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
            "topic": "kromi",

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



