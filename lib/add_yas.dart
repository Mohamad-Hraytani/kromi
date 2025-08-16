

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
class add_yas extends StatefulWidget {
String parent;
String objet_add;

   add_yas(this.parent,this.objet_add, );

  @override
  State<add_yas> createState() => _add_yasState();
}

class _add_yasState extends State<add_yas> {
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
  late List<Map<String,String>> number=[] ;
  void addColor(Color color) {
    setState(() {
      selectedColors.add(color_na[color]!);
    });
  }



     TextEditingController new_yas = TextEditingController();
    




  @override
  Widget build(BuildContext context) {

      var mode = MediaQuery.of(context).orientation; 


  
    return Column(mainAxisAlignment: MainAxisAlignment.start,
      children: [






text_place(new_yas,"yeni yaş"),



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
            child:showchoices2==0?CircularProgressIndicator() :showchoices2==1?Icon(Icons.task_alt_rounded,color: Colors.green,)  :
            IconButton(icon: Icon(Icons.add_business ,color: Colors.white.withOpacity(0.5),size:mode == Orientation.portrait ? 20 : 10,), 
            onPressed: ()async {  
              setState(() {
                showchoices2=0;
              });







              


List<String> m= [];
Map co ={};

if(isColorSelectionEnabled)
{

for(int i  =0 ; i<selectedColors.length ; i++){
m.add(selectedColors[i] .toString());
co.addAll({m[i]:"0"});
}




}



   if( isColorSelectionEnabled)

  { 
      var ref = FirebaseDatabase.instance.ref(widget.parent).child(widget.objet_add);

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


number.forEach((element) {
co.addAll(element);


 });

    });

FirebaseDatabase.instance.ref(widget.parent)
    
      . // وحطيناه بلرفرينسس يلي عنا بلفاير بيز
      child(widget.objet_add). // انشانا فئة جديدة حتى نسند بقلبا شغلات بدالة الست

   ref.child(new_yas.text.toString()).set //افتراضي  idيعطي القيمة المضافة
      (co);


        
      }
    
    
    
    

      
      
      }
      else{

    
    FirebaseDatabase.instance.ref(widget.parent)
    
      . // وحطيناه بلرفرينسس يلي عنا بلفاير بيز
      child(widget.objet_add). // انشانا فئة جديدة حتى نسند بقلبا شغلات بدالة الست

   ref.child(new_yas.text.toString()).set //افتراضي  idيعطي القيمة المضافة
      ("0");
      

      
      }})
      
      
      
      
      
     
        
/*         {
  "${i}yaş": "0"

      }
       */
      
 




  
  
            ,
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

