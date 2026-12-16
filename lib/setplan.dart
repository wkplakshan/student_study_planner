import "package:flutter/material.dart";
import "home.dart";

class SetPlanPage extends StatefulWidget{
  const SetPlanPage({super.key});

  @override
  State<StatefulWidget> createState() =>  SetPlanPageState();
  
}


class SetPlanPageState extends State<SetPlanPage>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:Colors.blue,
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
      )
    );
  }
  
}
