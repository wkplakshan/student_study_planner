import "package:flutter/material.dart";

class SetPlanPage extends StatefulWidget{
  const SetPlanPage({super.key});

  @override
  State<StatefulWidget> createState() =>  SetPlanPageState();
  
}


class SetPlanPageState extends State<SetPlanPage>{
  final TextEditingController _getSubjectName = TextEditingController();
  final TextEditingController _gettitle = TextEditingController();
  String subject = "";
  String title = "";

  double _selectmin = 60.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:const Color.fromARGB(255, 19, 73, 165),
        leading:IconButton(
          icon:Icon(Icons.arrow_back,size:18,color:Colors.white),
          onPressed:(){
            Navigator.pop(context);
          }
        ),
        title:Padding(
          padding:EdgeInsets.only(left: 20),
          child: Text(
                        "Study Planner",
                        style:TextStyle(
                          color:Colors.white,
                          fontWeight:FontWeight.bold,
                        )
                      ),
          )
      ),
      body:Container(
        decoration:BoxDecoration(
            color:const Color.fromARGB(179, 246, 244, 244),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10,30,10,30),
          child: SingleChildScrollView(
            child:Column(
              spacing:20,
            children:[
                Card(
                  elevation: 8,
                  child:Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Column(
                      spacing:20,
                      crossAxisAlignment:CrossAxisAlignment.stretch,
                      children:[
                        Text(
                          "Create your Study Plan",
                          style:TextStyle(
                            color:const Color.fromARGB(255, 19, 73, 165),
                            fontSize:16,
                            fontWeight:FontWeight.bold,
                          )
                          ),
                        TextField(
                          controller: _getSubjectName,
                          decoration:InputDecoration(
                            hintText:"Mobile Application Development",
        
                            prefixIcon: Icon(Icons.menu_book_rounded),
        
                            contentPadding:EdgeInsets.symmetric(horizontal: 20),
                            enabledBorder: OutlineInputBorder(
                              borderRadius:BorderRadius.circular(10),
                              borderSide:BorderSide(color:Colors.grey,width:1.0)
                              
                            ),
                            focusedBorder:OutlineInputBorder(
                              borderRadius:BorderRadius.circular(10),
                              borderSide:BorderSide(color: Colors.blueGrey,width:2.0)
                            )
        
                          )
        
                          
                        ),
                        TextField(
                          controller: _gettitle,
        
                          decoration:InputDecoration(
                            hintText:"Flutter Widgets",
        
                            prefixIcon:Icon(Icons.edit),
        
                            enabledBorder:OutlineInputBorder(
                              borderRadius:BorderRadius.circular(10),
                              borderSide:BorderSide(color:Colors.grey,width:1.0),
                            ),
                            focusedBorder:OutlineInputBorder(
                              borderRadius:BorderRadius.circular(10),
                              borderSide:BorderSide(color:Colors.blueGrey,width:2.0),
                            )
                          )
                        ),
                        Row(
                          mainAxisAlignment:MainAxisAlignment.spaceBetween,
                          children:[
                            Text("Study Duration"),
                            Text(
                              "Min: ${_selectmin.round()}",
                              style:TextStyle(
                                color:const Color.fromARGB(255, 19, 73, 165),
                                fontWeight:FontWeight.bold,
                              )
                              
                              )
                          ]
                        ),
                        Column(
                          children: [
                            Slider(
                              value:_selectmin,
                              activeColor: const Color.fromARGB(255, 19, 73, 165),
                              inactiveColor: Colors.grey,
                              divisions: 105,
                              min: 15,
                              max: 120,
                              onChanged:(newvalue){
                                setState(() {
                                  _selectmin = newvalue;
                                });
                              }
                            ),
                            Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "15 min",
                                style:TextStyle(
                                  fontSize:12,
                                )
                                ),
                              Text(
                                "120 min",
                                style:TextStyle(
                                  fontSize:12,
                                )
                                )
                          ]
                        ),
                          ],
                        ),
                        
                        ElevatedButton(
                          style:ElevatedButton.styleFrom(
                            backgroundColor:const Color.fromARGB(255, 19, 73, 165),
                            foregroundColor:Colors.white,
                          ),
                          onPressed: (){
                            setState((){
                              subject = _getSubjectName.text;
                              title = _gettitle.text;
                              _getSubjectName.clear();
                              _gettitle.clear();
                            });
                          }, child: Text("Create Your Study Plan")
                          )
                      ]
                    ),
                  )
                ),
                Card(
                  color: const Color.fromARGB(255, 206, 235, 249),
                  elevation:5,
                  child:Padding(
                    padding:EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "My Study Plan",
                          style:TextStyle(
                            color:const Color.fromARGB(255, 19, 73, 165),
                            fontWeight:FontWeight.bold
                          )
                          ),
                        Divider(color: const Color.fromARGB(255, 19, 73, 165),),
                        Text(
                          "Subject: $subject",
                          style:TextStyle(
                            fontWeight:FontWeight.bold,
                            color:Colors.blueGrey
                          )
                          ),
                        Text(
                          "Topic: $title",
                          style:TextStyle(
                            fontWeight:FontWeight.bold,
                            color:Colors.blueGrey
                          )
                          ),
                        Text(
                          "Duration: ${_selectmin.round()}",
                          style:TextStyle(
                            fontWeight:FontWeight.bold,
                            color:Colors.blueGrey
                          )
                          )
                      ],
                    ),
                  )
                )
        
            ]
          )
          ),
        ),
      )
    );
  }
  
}
