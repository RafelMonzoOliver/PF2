import 'package:flutter/material.dart';

class Widgetpage extends StatefulWidget {

  @override
  State<Widgetpage> createState() => _WidgetpageState();

  
}
//Widget Carrousel
class _WidgetpageState extends State<Widgetpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Carrousel y Painer"),
      ),
      //carrousel
      body:CarouselView(
        //es crea un index per saber cuants de widgets ha de crear
        itemExtent: 200, children:List<Widget>.generate(10,(int index){
          //painetr
          return CustomPaint(
            painter: MiDibujo(),
            child: Container(
              width: 100,
              height: 100,
              alignment: Alignment.center,
            ),
          );
        }))
    );
  }
}


class MiDibujo extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      //el color del dibuix
      ..color = Colors.blue
      //fa que el dibuix quedi buid en el centre
      ..style = PaintingStyle.stroke
      //la amplari de les linees
      ..strokeWidth = 4;

    //dibuixara un cercle 
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      60,
      paint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}