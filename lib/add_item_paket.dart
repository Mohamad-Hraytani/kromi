

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
class add_item_paket extends StatefulWidget {
String objet_add;
   add_item_paket(this.objet_add);

  @override
  State<add_item_paket> createState() => _add_item_paketState();
}

class _add_item_paketState extends State<add_item_paket> {
bool showchoices = false;
int showchoices2 = 2;
File? _image;
  String? _imageUrl;
  final ImagePicker _picker = ImagePicker();
      bool isColorSelectionEnabled = false;


 final List<Color> availableColors = [
    const Color.fromARGB(255, 224, 18, 3),//kir
    const Color.fromARGB(255, 4, 70, 6),//yes
    Colors.blue.shade200,//mavi
    Colors.blue.shade900,//sax
    Colors.orange.shade300,//somoon
        const Color.fromARGB(255, 253, 218, 164),//altin
      Colors.yellow,//sari
    Colors.purple.shade200,//lila

    Color.fromARGB(255, 255, 128, 170),//pempe
     Color.fromARGB(255, 240, 16, 91),//fusya
Colors.black,//seyah
Colors.white,//eyaz

Colors.brown.shade200,//pudra
Color.fromARGB(255, 77, 5, 0),//Bordo
 Color.fromARGB(255, 0, 18, 32),//lac
     const Color.fromARGB(255, 37, 23, 77),//mor


  ];


Map<Color , String>  color_na={
const Color.fromARGB(255, 224, 18, 3) : "Kirmizi",

Color.fromARGB(255, 4, 70, 6):"Yeşil",
Colors.blue.shade200:"Mavi",
Colors.blue.shade900: "Sax Mavi",
Colors.orange.shade300: "Somon",
Color.fromARGB(255, 253, 218, 164):"Altın",
Colors.yellow: "Sarı",
Colors.purple.shade200:"Lila",

    Color.fromARGB(255, 255, 128, 170): "Pempe",
Color.fromARGB(255, 240, 16, 91): "Fuşya", 
Colors.black:"Seyah",
Colors.white: "Beyaz",
Colors.brown.shade200:"Pudra",
Color.fromARGB(255, 77, 5, 0):"Bordo", 
 Color.fromARGB(255, 0, 18, 32): "Laçvert",
Color.fromARGB(255, 37, 23, 77): "Mor"




}  ;
Color? getColorFromValue(String value) {
  return color_na.entries
      .firstWhere((entry) => entry.value == value, orElse: () =>const MapEntry(Colors.black, ""))
      .key;
}







  // List of selected colors
  List<String> selectedColors = [];

  void addColor(Color color) {
    setState(() {
      selectedColors.add(color_na[color]!);
    });
  }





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
    
         TextEditingController paket_number= TextEditingController();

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




text_place(Model_Adi,"Model_Adı"),



   Switch(
    activeColor: Colors.deepPurple,
              value: isColorSelectionEnabled,
              onChanged: (value) {
                setState(() {
                  isColorSelectionEnabled = !isColorSelectionEnabled;
            //      if (!value) selectedColors.clear();
                });
              },
            ),



isColorSelectionEnabled?
Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
      children: [
        // Color selection grid
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: availableColors.map((color) {
            return GestureDetector(
              onTap: () => addColor(color),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black12),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
        Text("Renkleri seç:", style: TextStyle(fontSize: 16,color: Colors.white)),
        const SizedBox(height: 10),
        // Display selected colors
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: selectedColors.map((color) {
            return Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: getColorFromValue(color),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black26),
              ),
            );
          }).toList(),
        ),
      ],
    ),
    ):






text_place(paket_number,"paket_number"),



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
List<String> m= [];
Map co ={};

if(isColorSelectionEnabled)
{

for(int i  =0 ; i<selectedColors.length ; i++){
m.add(selectedColors[i] .toString());
co.addAll({m[i]:"0"});
}




}





   FirebaseDatabase.instance.ref(widget.objet_add)
    
      . // وحطيناه بلرفرينسس يلي عنا بلفاير بيز
      child(Model_Adi.text.toString()). // انشانا فئة جديدة حتى نسند بقلبا شغلات بدالة الست

   ref. //افتراضي  idيعطي القيمة المضافة
      set(
        isColorSelectionEnabled?
   co:paket_number.text.toString()
       
        
/*         {
  "${i}yaş": "0"

      }
       */
      );
 



});
  
  
            },),
            )


      ],
    );
  }

Widget text_place(TextEditingController tct, String lab){

return 
Container(width: 145,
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

