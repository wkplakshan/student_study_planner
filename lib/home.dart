import "package:flutter/material.dart";
import "setplan.dart";


class HomePage extends StatelessWidget{
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        backgroundColor:Colors.blue,
        title:Center(
          child:Text(
            "Study Mate",
            style:TextStyle(
              color:Colors.white,
              fontWeight:FontWeight.bold,
            )
            )
        )
        
      ),
      body:SingleChildScrollView(
        child:Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            spacing:20,
            children:[
              Center(
                child:SizedBox(
                width: 320,
                child:Card(
                  clipBehavior: Clip.antiAlias,
                  child:Image.asset("assets/student_study.jpeg"),
                )
              )
              ),
              Padding(
                padding: const EdgeInsets.only(top: 50),
                child: Column(
                  spacing:10,
                  children: [
                    Text(
                      "Welcome to StudyMate",
                      style:TextStyle(
                        color:Colors.blue,
                        fontSize:20,
                      )
                    ),
                    Text(
                      "Plan. Study. Achieve.",
                      style:TextStyle(
                        fontWeight:FontWeight.bold
                      )
                    ),
                    Text(
                      "Organize your study sessions and achieve your learning goals.",
                      style:TextStyle(
                        fontSize:10,
                        color:const Color.fromARGB(255, 119, 119, 119)
                      )
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 100,0,0),
                child: ElevatedButton(
                  style:ElevatedButton.styleFrom(
                    backgroundColor:Colors.blue,
                    foregroundColor:Colors.white
                  ),
                  child:Row(
                    spacing: 10,
                    mainAxisAlignment:MainAxisAlignment.center,
                
                    children:[
                      Text("Get Started"),
                      Icon(Icons.arrow_forward,size:11)
                    ]
                  ),
                  onPressed:(){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:(context) =>  SetPlanPage(),
                      )
                    );
                  }
                ),
              )


            ]
          ),
        )
      )

    );
  }

}