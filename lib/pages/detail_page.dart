import 'package:flutter/material.dart';
class DetailPage extends StatefulWidget {
  String image, name, location, date, detail, price ;
  DetailPage({required this.date
    , required this.detail
    , required this.image
    , required this.location
    , required this.name
    , required this.price});
  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Stack(
            children: [Image.asset(
                "images/PalestinianEmbroidery.png",
                height: MediaQuery.of(context).size.height/2,
                width:MediaQuery.of(context).size.width,
                fit:BoxFit.cover),
              Container(
                height: MediaQuery.of(context).size.height/2,
                width:MediaQuery.of(context).size.width,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap:(){
                        Navigator.pop(context);
                      },
                      child: Container(
                        padding: EdgeInsets.all(8),
                        margin: EdgeInsets.only(top:40.0,left: 30.0),
                        decoration: BoxDecoration(color:Colors.white ,
                            borderRadius:BorderRadius.circular(30) ),
                        child: Icon(Icons.arrow_back_ios_new_outlined ,
                        color: Colors.black,),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(left:20.0),
                      width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(color:Colors.black45),
                    child: Column(
                      crossAxisAlignment:CrossAxisAlignment.start ,
                      children: [
                        Text("Palestinian Embroidery Basics" ,
                          style: TextStyle(color: Colors.white ,
                          fontSize: 20.0 , fontWeight: FontWeight.bold),),
                        Row(
                          children: [
                            Icon(Icons.calendar_month , color: Colors.white,),
                            SizedBox(width:10.0,),
                            Text("22 March 2026 " ,
                              style: TextStyle(color: Colors.white,
                              fontSize: 18.0 ,
                              ),),
                            Icon(Icons.location_on_outlined, color: Colors.white,),
                            SizedBox(width:10.0,),
                            Text("Ramallah – Art Center " ,
                              style: TextStyle(color: Colors.white,
                                fontSize: 18.0 ,
                              ),),
                          ],
                        ),
                        SizedBox(height: 20.0,),
                      ],
                    ),)
                  ],
                ),
              )
          ]),
          SizedBox(height: 20.0,),
            Padding(
              padding: const EdgeInsets.only(left:20),
              child: Text("About workshop" ,
              style:
              TextStyle(
                  color: Colors.black ,
                  fontSize: 20.0 ,
                  fontWeight: FontWeight.bold),),
            ),
            SizedBox(height: 10.0,),
            Padding(
              padding: const EdgeInsets.only(left:20),
              child: Text("Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make took a galley of type and scrambled it to make." ,
                style:
                TextStyle(
                    color: Colors.black87 ,
                    fontSize: 18.0 ,
                    fontWeight: FontWeight.w500),),
            ),
            Padding(
              padding: const EdgeInsets.only(left:20.0,right: 30.0),
              child: Row(children: [
                Text("Number of Seats to Book" ,
                  style:
                  TextStyle(
                      color: Colors.black ,
                      fontSize: 23.0 ,
                      fontWeight: FontWeight.bold),),
                SizedBox(width: 40,) ,
                Container(
                  width: 50,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black54 ,
                    width: 2.0) ,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                     Text(
                       "+" ,
                       style: TextStyle(color: Colors.black ,
                       fontSize: 25.0),
                     ) ,
                      Text(
                        "3" ,
                        style: TextStyle(color:Color(0xff6351ec) ,
                            fontSize: 25.0 ,
                            fontWeight: FontWeight.bold),
                      ),
                      Text(
                        "-" ,
                        style: TextStyle(color: Colors.black ,
                            fontSize: 25.0),
                      )
                    ],
                  ),
                )
              ],),
            ) ,
            SizedBox(height: 20.0,) ,
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Row(
                children: [
                  Text(
                    "Amount : 50 NIS" ,
                    style:TextStyle(
                      color:Color(0xff6351ec),
                      fontSize: 23.0 ,
                      fontWeight: FontWeight.bold
                    )
                  ),
                  SizedBox(width : 30.0 ) ,
                  Container(
                    width: 170,
                    height:50 ,
                    decoration: BoxDecoration(
                      color: Color(0xff6351ec),
                      borderRadius: BorderRadius.circular(10)
                     ),
                    child: Center(
                      child: Text(
                        "Book Now" ,
                        style: TextStyle(
                          color: Colors.white ,
                          fontSize: 25.0 ,
                          fontWeight: FontWeight.bold
                        ),
                      ),
                    ),
                  )
                ],
              ),
            )
        ],
        ),
      ),
    );
  }
}
