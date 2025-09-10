import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'PuzzlePage.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  //Lock app Portrait only
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'Puzzle Art',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget{
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>{
  String dropDownValue = '3X3';

  var items = [
    '3X3',
    '4X4',
  ];

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset("assets/background_image/background.jpg",fit: BoxFit.cover,),
          ),
          SafeArea(
            child:Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('PUZZLE',style: TextStyle(
                    fontSize: 70,fontWeight: FontWeight.bold,color: Colors.white,
                      shadows: [
                        Shadow(
                          blurRadius: 3,
                          color: Colors.black87,
                          offset: Offset(5,5),
                        )
                      ],
                  ),),
                  SizedBox(height: 20,),
                  Text('SELECT DIFFICULTY',style: TextStyle(
                    fontWeight: FontWeight.bold,fontSize: 24,color: Colors.white,
                  ),),
                  SizedBox(height: 10,),
                  Container(
                    height: 80,
                    width: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Color(0xFF001133),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 30),
                    child: Center(
                      child: DropdownButtonHideUnderline(child:
                        DropdownButton(
                          value: dropDownValue,
                          dropdownColor: Colors.black,
                          isExpanded: true,
                          borderRadius: BorderRadius.circular(12),
                          items: items.map((String items){
                            return DropdownMenuItem(value: items,child: Text(items,style:
                              TextStyle(
                                fontSize: 26,fontWeight: FontWeight.bold,color: Colors.white,
                              ),),);
                          }).toList(),
                          onChanged: (String? newValue){
                            setState(() {
                              dropDownValue = newValue!;
                            });
                          },
                          icon: Icon(Icons.arrow_drop_down,color: Colors.white,),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 100,),
                  ElevatedButton(
                    onPressed: (){
                      Navigator.push(context,MaterialPageRoute(
                           builder: (context) => PuzzlePage(data:dropDownValue),
                      ));
                    },
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 10,
                      backgroundColor: Color(0xFF65f54c),
                      padding: EdgeInsets.only(top: 20,bottom: 20,left: 60,right: 60),
                    ),
                    child: Text('START',style: TextStyle(
                        fontWeight: FontWeight.bold,fontSize: 35,color: Colors.white,
                      ),textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ]
      ),
    );
  }
}