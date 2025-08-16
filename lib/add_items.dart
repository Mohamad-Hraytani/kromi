

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
class additems extends StatefulWidget {
String objet_add;
   additems(this.objet_add);

  @override
  State<additems> createState() => _additemsState();
}

class _additemsState extends State<additems> {
bool showchoices = false;
int showchoices2 = 2;
File? _image;
  String? _imageUrl;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(int o) async {
    final pickedFile = await _picker.pickImage(source:o==1?ImageSource.camera: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }
String accessToken = "1e85ebc1bd7e111f6817fcef865400c20348de66";
String refreshToken = "abeb6d5c02755ed262afbd964f3702c2275a4a5f";
String clientId = "b0ebfc233cbce94";
String clientSecret = "64344a381019c4abcccf280acf21fc31f685b67";


  Future<void> _refreshAccessToken() async {
    final url = Uri.parse("https://api.imgur.com/oauth2/token");
    final response = await http.post(url, body: {
      "refresh_token": refreshToken,
      "client_id": clientId,
      "client_secret": clientSecret,
      "grant_type": "refresh_token",
    });

    final data = jsonDecode(response.body);
    if (data["access_token"] != null) {
      accessToken = data["access_token"];
      refreshToken = data["refresh_token"]; // يمكن أن يتغير أيضًا
      print("🔁 Token Refreshed");
    } else {
      print("❌ Failed to refresh token: ${data}");
    }
  }

  Future<String?> _uploadToImgur() async {
    if (_image == null) return"";

    final bytes = await _image!.readAsBytes();
    final base64Image = base64Encode(bytes);

    final url = Uri.parse("https://api.imgur.com/3/image");
    final response = await http.post(
      url,
      headers: {
        "Authorization": "Bearer $accessToken",
      },
      body: {
        "image": base64Image,
        "type": "base64",
      },
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data['success'] == true) {
      setState(() {
        _imageUrl = data["data"]["link"];
        showchoices2=1;
             
      });

      print("✅ Uploaded: $_imageUrl");
/*   Future.delayed(Duration(seconds: 3),() {
     Navigator.pop(context);
  },); */
      return _imageUrl;
    } else if (response.statusCode == 401) {
      // Token expired or invalid, refresh it and retry
      print("⚠️ Access token expired, refreshing...");
      await _refreshAccessToken();
      await _uploadToImgur();
    } else {
      print("❌ Upload Failed: ${data}");
    }
  }



Map<String, String> ss(int a , int b){
Map<String,String> l ={} ; 
for (var i =a ; i <=b ; i++) {
  l["${i}yaş"] = "0";
 }


return l;

}

     TextEditingController Model_Adi = TextEditingController();
     TextEditingController small = TextEditingController();
      TextEditingController larg = TextEditingController();


  @override
  Widget build(BuildContext context) {

      var mode = MediaQuery.of(context).orientation; 
    return Column(mainAxisAlignment: MainAxisAlignment.start,
      children: [


 AnimatedOpacity(
  opacity: showchoices?1:0,
  duration: Duration(seconds: 1),
  child:   Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
          Align(
          alignment: Alignment(0.02 , 0.80),
          child: Container(
            width:mode == Orientation.portrait ? 40 : 20,
            height: mode == Orientation.portrait ? 40 : 20,
            decoration: BoxDecoration(
            color: Color(0xFF253F5D) ,
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(color: Colors.white  ,blurRadius: 20)]
            ),
            child: IconButton(icon: Icon(Icons.camera_alt_outlined ,color: Colors.white.withOpacity(0.5),size:mode == Orientation.portrait ? 20 : 10,), 
            onPressed: ()async {  
   _pickImage(1);
  
            },),
            )),
          Align(
          alignment: Alignment(-0.02 , 0.80),
          child: Container(
            width:mode == Orientation.portrait ? 40 : 20,
            height: mode == Orientation.portrait ? 40 : 20,
            decoration: BoxDecoration(
            color: Color(0xFF253F5D) ,
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(color: Colors.white  ,blurRadius: 20)]
            ),
            child: IconButton(icon: Icon(Icons.image ,color: Colors.white.withOpacity(0.5),size:mode == Orientation.portrait ? 20 : 10,), 
            onPressed: ()async {  
     _pickImage(2);

  
  
            },),
            )),
  
  
  
  ],),
),

        Align(
        alignment: Alignment(0 , 0.88),
        child: Container(
          width:mode == Orientation.portrait ? 65 : 45,
          height: mode == Orientation.portrait ? 65 : 45,
          decoration: BoxDecoration(
          color: Color(0xFF253F5D) ,
          borderRadius: BorderRadius.circular(50),
          boxShadow: [
            BoxShadow(color: Colors.white  ,blurRadius: 20)]
          ),
          child: IconButton(icon: Icon(Icons.camera_enhance_rounded ,color: Colors.white.withOpacity(0.5),size:mode == Orientation.portrait ? 40 : 30,), 
          onPressed: ()async {  
 setState(() {
   showchoices = !showchoices;
 });
 
          },),
          )),








text_place(Model_Adi,"Model_Adi"),





widget.objet_add=="Models"?Container():widget.objet_add=="paket"?Container(): widget.objet_add=="Kumaş"?Container():



Row(
  mainAxisAlignment: MainAxisAlignment.center,
  
  children: [

    text_place(small,"En küçük yaş"),
 text_place(larg,"En büyük yaş"),


],),

          SizedBox(height: 40,),


Container(
            width:mode == Orientation.portrait ? 40 : 20,
            height: mode == Orientation.portrait ? 40 : 20,
            decoration: BoxDecoration(
            color: Color(0xFF253F5D) ,
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(color: Colors.white  ,blurRadius: 20)]
            ),
            child:showchoices2==0?CircularProgressIndicator() :showchoices2==1?Icon(Icons.task_alt_rounded,color: Colors.green,)  :IconButton(icon: Icon(Icons.add_business ,color: Colors.white.withOpacity(0.5),size:mode == Orientation.portrait ? 20 : 10,), 
            onPressed: ()async {  
              setState(() {
                showchoices2=0;
              });
_uploadToImgur().then((url) {

FirebaseFirestore.instance
.collection(widget.objet_add).add({'name': Model_Adi.text.toString(),'image_url':url.toString() });
          

}).whenComplete((){
 if( widget.objet_add=="Models"||widget.objet_add=="paket"||widget.objet_add=="Kumaş")
 return null;
 else{for (var i =int.parse(small.text.toString()) ; i <=int.parse(larg.text.toString()) ; i++) {
 FirebaseDatabase.instance.ref(widget.objet_add)
    
      . // وحطيناه بلرفرينسس يلي عنا بلفاير بيز
      child(Model_Adi.text.toString()). // انشانا فئة جديدة حتى نسند بقلبا شغلات بدالة الست

   ref. //افتراضي  idيعطي القيمة المضافة
      set(
        
        ss(int.parse(small.text.toString()),int.parse(larg.text.toString()))
        
      );
  


}
 
}


});
  
  
            },),
            )


      ],
    );
  }


Widget text_place(TextEditingController tct,String lab){

return 
Container(
  width: 135,
  child:   TextField(controller:tct ,
  
  
  
  decoration: InputDecoration(
          filled: true,
  
  hintText: lab,
          labelStyle: TextStyle(color: Colors.blue.shade900),
        
          border: OutlineInputBorder(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(20), // ✅ Top-right corner
              bottomLeft: Radius.circular(20), // ✅ Bottom-left corner
            ),
            borderSide: BorderSide(color: Colors.blue, width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(20),
              bottomLeft: Radius.circular(20),
            ),
            borderSide: BorderSide(color: Colors.blue.shade800, width: 2.5),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(20),
              bottomLeft: Radius.circular(20),
            ),
            borderSide: BorderSide(color: Colors.blue.shade400, width: 1.5),
          ),
        ),),
);




}

}


/*  */