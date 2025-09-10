import 'package:flutter/material.dart';
import 'dart:async';
import 'package:lottie/lottie.dart';

class PuzzlePage extends StatefulWidget{
  final String data;

  PuzzlePage({required this.data});

  @override
  _PuzzlePageState createState() => _PuzzlePageState();
}

class _PuzzlePageState extends State<PuzzlePage> with SingleTickerProviderStateMixin{
  Color moveTimerColor = Colors.black54;
  double opacityLevel = 0;
  List<String?> board =[];
  List<String?> board2 =[];

  List<String?> realBoard = [];
  List<String?> realBoard2 = [];

  @override
  void initState(){
    super.initState();
    Future.delayed(Duration(milliseconds: 50),(){
      setState(() {
        opacityLevel = 1;
      });
    });
    realBoard = [
      "assets/images/00.jpg",
      "assets/images/10.jpg",
      "assets/images/20.jpg",
      "assets/images/01.jpg",
      "assets/images/11.jpg",
      "assets/images/21.jpg",
      "assets/images/02.jpg",
      "assets/images/12.jpg",
      null,
    ];
    realBoard2 = [
      "assets/images/image1x1.jpg",
      "assets/images/image1x2.jpg",
      "assets/images/image1x3.jpg",
      "assets/images/image1x4.jpg",
      "assets/images/image2x1.jpg",
      "assets/images/image2x2.jpg",
      "assets/images/image2x3.jpg",
      "assets/images/image2x4.jpg",
      "assets/images/image3x1.jpg",
      "assets/images/image3x2.jpg",
      "assets/images/image3x3.jpg",
      "assets/images/image3x4.jpg",
      "assets/images/image4x1.jpg",
      "assets/images/image4x2.jpg",
      "assets/images/image4x3.jpg",
      null,
    ];
    resetBoard();
  }

  int counter = 0;
  int moveCounter = 0;

  int minutes = 0;
  int seconds = 0;

  Timer? _timer;

  void resetBoard() {
    board = [
      "assets/images/00.jpg",
      "assets/images/10.jpg",
      "assets/images/20.jpg",
      "assets/images/01.jpg",
      "assets/images/11.jpg",
      "assets/images/21.jpg",
      "assets/images/02.jpg",
      "assets/images/12.jpg",
      null,
    ];
    board.shuffle();

    board2 = [
      "assets/images/image1x1.jpg",
      "assets/images/image1x2.jpg",
      "assets/images/image1x3.jpg",
      "assets/images/image1x4.jpg",
      "assets/images/image2x1.jpg",
      "assets/images/image2x2.jpg",
      "assets/images/image2x3.jpg",
      "assets/images/image2x4.jpg",
      "assets/images/image3x1.jpg",
      "assets/images/image3x2.jpg",
      "assets/images/image3x3.jpg",
      "assets/images/image3x4.jpg",
      "assets/images/image4x1.jpg",
      "assets/images/image4x2.jpg",
      "assets/images/image4x3.jpg",
      null,
    ];
    board2.shuffle();
  }

  bool checkResult(){
    if(widget.data == '3X3') {
      for (int i = 0; i < realBoard.length; i++) {
        if (board[i] != realBoard[i]) {
          return false;
        }
      }
      return true;
    }
    else{
      for(int i = 0; i < realBoard2.length; i++){
        if(board2[i] != realBoard2[i]){
          return false;
        }
      }
      return true;
    }
  }

  void StartTimer() async {
    _timer = Timer.periodic(Duration(seconds: 1),(timer){
      setState(() {
        seconds++;
        if(seconds == 60) {
          seconds = 0;
          minutes++;
        }
      });
    });
  }

  void StopTimer(){
    _timer?.cancel();
  }

  void onTapTile(int index){
    int emptyIndex = widget.data == '3X3'?board.indexOf(null):board2.indexOf(null);

    if(widget.data == '3X3' && isEmptyNear(index,emptyIndex)){
      board[emptyIndex] = board[index];
      board[index] = null;
    }
    if(widget.data == '4X4' && isEmptyNear(index,emptyIndex)){
      board2[emptyIndex] = board2[index];
      board2[index] = null;
    }
    //increases move Counter
    moveCounter++;
  }

  bool isEmptyNear(int index1,int index2){
    //Converting index to Row and Col
    int row1 = widget.data == '3X3'?index1 ~/ 3:index1 ~/ 4;
    int row2 = widget.data == '3X3'?index2 ~/ 3:index2 ~/4;

    int col1 = widget.data == '3X3'?index1 % 3:index1 % 4;
    int col2 = widget.data == '3X3'?index2 % 3:index2 % 4;

    return (row1 == row2 && (col1 - col2).abs() == 1) ||
        (col1 == col2 && (row1 - row2).abs() == 1);
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: AnimatedOpacity(opacity: opacityLevel, duration: Duration(seconds: 1),
        child: Stack(
          children: [
            SizedBox.expand(
              child: Image.asset("assets/background_image/background.jpg",fit: BoxFit.cover,),
            ),
            SafeArea(child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 30,vertical: 30),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'Moves: $moveCounter',
                        style: TextStyle(
                          fontSize: 26,fontWeight: FontWeight.bold,color: moveTimerColor,
                        ),
                      ),
                      Spacer(),
                      Text(
                        'Time. ${minutes.toString().padLeft(2,'0')}:${seconds.toString().padLeft(2,'0')}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,fontSize: 26,color: moveTimerColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 50,),
                  Container(
                    height: widget.data == '3X3'?300:400,
                    width: widget.data == '3X3'?300:400,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: widget.data == '3X3'?3:4,
                        crossAxisSpacing: 6,
                        mainAxisSpacing: 6,
                      ),
                      itemCount: widget.data == '3X3'?9:16,
                      itemBuilder: (context,index) {
                        final imagePath = widget.data == '3X3'?board[index]:board2[index];

                        if(imagePath == null){
                          return Container(color: Colors.black12,);
                        }

                        return GestureDetector(
                          onTap: (){
                            setState(() {
                              if(moveTimerColor == Colors.black54){
                                moveTimerColor = Colors.black;
                              }
                              if(_timer == null || !_timer!.isActive){
                                StartTimer();
                              }
                              onTapTile(index);
                              if(checkResult()){
                                showDialog(
                                    barrierDismissible: false,
                                    context: context,
                                    builder: (context){
                                      _timer?.cancel();
                                      minutes = 0;
                                      seconds = 0;
                                      moveCounter = 0;
                                      return Dialog(
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                        child: Container(
                                          height: 400,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [Colors.greenAccent,Colors.purpleAccent,Colors.deepOrange],
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                            ),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          padding: EdgeInsets.all(20),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Text('🎉 Winner!',style: TextStyle(
                                                fontWeight: FontWeight.bold,fontSize: 24,fontFamily: 'Caprasimo',color: Colors.redAccent
                                              ),),
                                              Lottie.asset(
                                                'assets/animation/Winner.json',
                                                width: 200,
                                                height: 200,
                                                repeat: false,
                                              ),
                                              //const SizedBox(height: 20,),
                                              const Text('Congratulations',style: TextStyle(
                                                  fontWeight: FontWeight.bold,fontSize: 23,color: Colors.lightGreenAccent,
                                                ),),
                                              const Text('You Have Won!',style: TextStyle(
                                                fontWeight: FontWeight.bold,fontSize: 20,color: Colors.lightGreenAccent,
                                              ),),
                                              SizedBox(height: 10,),
                                              TextButton(
                                                style: TextButton.styleFrom(
                                                  shadowColor: Colors.black,
                                                  elevation: 2,
                                                  backgroundColor: Color(
                                                      0xff9dfb8d),
                                                  padding: EdgeInsets.symmetric(horizontal: 40),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(20),
                                                  )
                                                ),
                                                onPressed: (){
                                                  Navigator.pop(context);
                                                  Navigator.pop(context);
                                                },
                                                child: const Text('OK',style: TextStyle(fontSize: 26,fontWeight: FontWeight.bold,color: Colors.white),),
                                              ),
                                            ],
                                          ),
                                        ),
                                        // actions: [
                                        //   TextButton(
                                        //     onPressed: (){
                                        //       Navigator.pop(context);
                                        //       Navigator.pop(context);
                                        //     },
                                        //     child: const Text('OK'),
                                        //   ),
                                        // ],
                                      );
                                    }
                                );
                              }
                            });
                          },
                          child: Image.asset(imagePath,fit: BoxFit.cover,),
                        );
                      },
                    ),
                  ),
                  widget.data == '3X3'?SizedBox(height: 50,):SizedBox(height: 2,),
                  ElevatedButton(
                    onPressed: (){
                      setState(() {
                        counter = 0;
                        moveCounter = 0;
                        seconds = 0;
                        minutes = 0;
                        moveTimerColor = Colors.black54;
                        resetBoard();
                        _timer?.cancel();
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      shape: CircleBorder(),
                      padding: EdgeInsets.all(20),
                    ),
                    child: Center(
                      child: Icon(Icons.restart_alt,size: 40,color: Colors.white,),
                    ),
                  ),
                  widget.data == '3X3'?SizedBox(height: 50,):SizedBox(height: 30,),
                  Opacity(
                    opacity: 0.6,
                    child: widget.data == '3X3'?Image.asset("assets/images/luffyImage.jpg",width: 200,height: 200,):
                    Image.asset("assets/images/chrishtmas.jpg",width: 200,height: 200,),
                  ),
                ],
              ),
            ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose(){
    _timer?.cancel();
    super.dispose();
  }
}