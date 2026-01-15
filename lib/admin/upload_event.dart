import 'package:flutter/material.dart';
class UploadEvent extends StatefulWidget {
  const UploadEvent({super.key});

  @override
  State<UploadEvent> createState() => _UploadEventState();
}

class _UploadEventState extends State<UploadEvent> {
  final List<String> eventCatrgory=["Embroidery & Textile Workshops","Pottery & Ceramics Workshops","Painting & Drawing","Handmade CraftsWorkshops"];
  String? value;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: 40,left: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              GestureDetector(
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.arrow_back_ios_outlined)),
              SizedBox(width: MediaQuery.of(context).size.width/5),
              Text("Upload Event",
                style: TextStyle(
                  color: Colors.deepPurpleAccent,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              )

            ],),
            SizedBox(height: 20,),
            Center(
              child: Container(
                height: 150,
                width: 150,
                child:
                Icon(Icons.camera_alt_outlined),
                decoration: BoxDecoration(
                    border: Border.all(
                        color: Colors.black45,
                        width: 2.5),
                    borderRadius:BorderRadius.circular(20)

                ),
              ),
            ),
            SizedBox(height: 30.0,),
            Text("Event name",
              style: TextStyle(
                color:Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 10.0),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Color(0xffececf8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextField(
                decoration:InputDecoration(
                    border: InputBorder.none,
                    hintText: "Enter Event name"
                ) ,
              ),

            ),
            SizedBox(height: 30.0),
            Text("Ticket Price",
              style: TextStyle(
                color:Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 10.0),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Color(0xffececf8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextField(
                decoration:InputDecoration(
                    border: InputBorder.none,
                    hintText: "Enter Ticket Price"
                ) ,
              ),

            ),
            SizedBox(height: 30.0),
            Text("Select Category",
              style: TextStyle(
                color:Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 10.0),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Color(0xffececf8),
                borderRadius: BorderRadius.circular(10),
              ),
              child:DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  items: eventCatrgory.map((item)=>DropdownMenuItem(
                      value: item,
                      child: Text(item,
                        style: TextStyle(
                            fontSize: 18.0,
                            color: Colors.black),))).toList(),
                  onChanged:((value)=> setState(() {
                    this.value=value;
                  })),
                  dropdownColor:Colors.white,
                  hint: Text("Select Category"),
                  iconSize: 36,
                  icon:Icon(Icons.arrow_drop_down,
                    color: Colors.black,) ,
                  value: value,
                ),
              ),


            ),
            SizedBox(height: 30.0),
            Text("Event Details",
              style: TextStyle(
                color:Colors.black,
                fontSize: 22,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 10.0),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                color: Color(0xffececf8),
                borderRadius: BorderRadius.circular(10),
              ),
              child: TextField(
                maxLines: 6,
                decoration:InputDecoration(
                    border: InputBorder.none,
                    hintText: "what will be on the event......."
                ) ,
              ),

            ),
            SizedBox(height: 20.0,),
            Center(
              child: Container(
                height:50 ,
                decoration: BoxDecoration(
                    color: Colors.deepPurpleAccent,
                    borderRadius: BorderRadius.circular(10)
                ),
                width: 200,
                child: Center(
                  child: Text("Upload ",
                    style: TextStyle(
                      color:Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            )

          ],
        ),
      ),
    ) ;
  }
}