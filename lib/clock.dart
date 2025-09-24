import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:async';

class Circle {
  double posX;
  double posY;
  double minHandStX, minHandStY, minHandEdX = 0.0, minHandEdY = 0.0;
  double hourHandStX, hourHandStY, hourHandEdX = 0.0, hourHandEdY = 0.0;
  int totMinAng = 0, totHourAng = 0;
  int meetMinAng = 0, meetHourAng = 0;
  double minHandLen, hourHandLen;
  int circleMul = 360;
  bool isActive = false;

  Circle(double x, double y, double minAng, double hourAng, double radius): posX=x, posY=y, minHandStX=x, minHandStY=y, hourHandStX=x, hourHandStY=y, minHandLen=0.9*radius, hourHandLen=0.6*radius{
    setAng(hourAng.toInt(), minAng.toInt());
  }

  void setAng(int hourAng, int minAng) {
    totHourAng += hourAng;
    totMinAng += minAng;

    double hourHandAng = (totHourAng+90)*pi/180;
    double minHandAng = (totMinAng+90)*pi/180;
    
    minHandEdX = minHandStX + minHandLen*sin(minHandAng);
    minHandEdY = minHandStY + minHandLen*cos(minHandAng);

    hourHandEdX = hourHandStX + hourHandLen*sin(hourHandAng);
    hourHandEdY = hourHandStY + hourHandLen*cos(hourHandAng); 
  }

  void setMeet(int mH, int mM) {
    meetHourAng = circleMul+mH;
    meetMinAng = circleMul+mM;
    circleMul += 360;
  }

  void setActive(bool ac) {
    isActive = ac;
  }

  void exactMatch() {
    setAng(meetHourAng-totHourAng, meetMinAng-totMinAng);
  }
}

class Clock extends ChangeNotifier {
  static final Clock _instance = Clock._internal();
  double circleRadius = 20;
  int columns = 8;
  int rows = 12;
  double circleOffset;
  double centerOffset = 0;
  int circles;
  List<Circle> circleArr = List<Circle>.from([]);

  int r() {
    final random = Random();
    return (random.nextDouble()*360).toInt();
  }

  void updateTime(int time, (int, int) stX) {
    var timeValues = [
      [
        (r(), r(), false), (0, 225, true), (180, 315, true), (r(), r(), false),
        (270, 45, true), (270, 45 , true), (270, 135, true), (270, 135, true),
        (90, 270, true), (270, 90, true), (90, 270, true), (90, 270, true),
        (90, 315, true), (90, 315, true), (90, 225, true), (90, 225, true),
        (r(), r(), false), (0, 135, true), (180, 45, true), (r(), r(), false),
      ],
      [
        (r(), r(), false), (0, 225, true), (180, 270, true), (r(), r(), false),
        (0, 45, true), (180, 270, true), (90, 270, true), (r(), r(), false),
        (r(), r(), false), (90, 270, true), (90, 270, true), (r(), r(), false),
        (270, 0, true), (180, 90, true), (90, 0, true), (180, 270, true),
        (90, 0, true), (180, 0, true), (180, 0, true), (180, 90, true),
      ],
      [
        (0, 270, true), (180, 0, true), (180, 0, true), (180, 270, true),
        (90, 0, true), (180, 0, true), (180, 180, true), (90, 270, true),
        (270, 0, true), (180, 0, true), (180, 0, true), (180, 90, true),
        (90, 270, true), (0, 0, true), (0, 180, true), (270, 180, true),
        (90, 0, true), (180, 0, true), (180, 0, true), (180, 90, true),
      ],
      [
        (0, 270, true), (180, 0, true), (180, 0, true), (180, 270, true),
        (90, 0, true), (180, 0, true), (180, 270, true), (270, 90, true),
        (r(), r(), false), (0, 180, true), (180, 180, true), (90, 270, true),
        (270, 0, true), (180, 0, true), (180, 90, true), (90, 270, true),
        (0, 90, true), (180, 0, true), (180, 0, true), (90, 180, true),
      ],
      [
        (r(), r(), false), (r(), r(), false), (270, 225, true), (r(), r(), false),
        (r(), r(), false), (45, 225, true), (90, 270, true), (r(), r(), false),
        (270, 45, true), (0, 45, true), (90, 0, true), (180,180, true),
        (90, 0, true), (180, 270, true), (270, 0, true), (180, 180, true),
        (r(), r(), false), (90, 90, true), (90, 90, true), (r(), r(), false),
      ],
      [
        (0, 270, true), (180, 0, true), (180, 0, true), (180, 270, true),
        (90, 270, true), (0, 0, true), (180, 0, true), (180, 90, true),
        (90, 0, true), (180, 0, true), (180, 0, true), (180, 270, true),
        (270, 0, true), (180, 0, true), (180, 180, true), (90, 270, true),
        (0, 90, true), (180, 0, true), (180, 0, true), (180, 90, true),
      ],
      [
        (0, 270, true), (180, 0, true), (180, 0, true), (180, 270, true),
        (90, 270, true), (0, 270, true), (180, 0, true), (180, 90, true),
        (90, 270, true), (0, 90, true), (180, 0, true), (180, 270, true),
        (90, 270, true), (0, 0, true), (180, 180, true), (90, 270, true),
        (90, 0, true), (180, 0, true), (180, 0, true), (180, 90, true),
      ],
      [
        (0, 270, true), (180, 0, true), (180, 0, true), (180, 270, true),
        (90, 0, true), (180, 0, true), (180, 225, true), (90, 225, true),
        (r(), r(), false), (270, 45, true), (270, 45, true), (r(), r(), false),
        (r(), r(), false), (90, 270, true), (90, 270, true), (r(), r(), false),
        (r(), r(), false), (90, 0, true), (90, 180, true), (r(), r(), false),
      ],
      [
        (0, 270, true), (0, 180, true), (180, 0, true), (180, 270, true),
        (90, 315, true), (r(), r(), false), (r(), r(), false), (90, 225, true),
        (r(), r(), false), (135, 215, true), (45, 315, true), (r(), r(), false),
        (45, 270, true), (r(), r(), false), (r(), r(), false), (135, 270, true),
        (90, 0, true), (180, 0, true), (180, 0, true), (180, 90, true),
      ],
      [
        (270, 0, true), (180, 0, true), (180, 0, true), (180, 270, true),
        (90, 270, true), (0, 0, true), (180, 180, true), (90, 270, true),
        (90, 0, true), (180, 0, true), (180, 270, true), (270, 90, true),
        (0, 270, true), (180, 0, true), (180, 90, true), (90, 270, true),
        (0, 90, true), (180, 0, true), (180, 0, true), (90, 180, true),
      ]
    ];
    final value = timeValues[time];
    int rows = 5;
    int cols = 4;
    int fullCol = 12;
    for (int i=stX.$1; i<stX.$1+rows; i++) {
      for (int j=stX.$2; j<stX.$2+cols; j++) {
        (int, int, bool) v = value[(i-stX.$1)*cols+j-stX.$2];
        circleArr[(j-1)*fullCol+i+1].setMeet(v.$1, v.$2);
        circleArr[(j-1)*fullCol+i+1].setActive(v.$3);
      }
    }
  }

  void setTime() {
      DateTime currentDateTime = DateTime.now();
      final hourTenth = (currentDateTime.hour/10).toInt();
      final hourOnes = currentDateTime.hour%10;

      final minTenth = (currentDateTime.minute/10).toInt();
      final minOnes = currentDateTime.minute%10;

      updateTime(hourTenth, (0, 1));
      updateTime(hourOnes, (0, 5));
      updateTime(minTenth, (5, 1));
      updateTime(minOnes, (5, 5));
  }

  Clock._internal(): circles=0, circleOffset=0 {
    circleOffset = 2*circleRadius;
    circles = columns*rows;
    for (int i=0; i<columns; i++) {
      for (int j=0; j<rows; j++) {
        circleArr.add(
          Circle(i*(circleOffset+2), j*(circleOffset+2), r().toDouble(), r().toDouble(), circleRadius)
        );
      }
    }
  }

  void newTime(Timer ?timer) async {
    setTime();
    int a1, a2;
    
    bool cont = true;
    while (cont) {
      cont = false;
      for (int i=0; i<circles; i++) {
        if (circleArr[i].totHourAng<circleArr[i].meetHourAng || circleArr[i].totMinAng<circleArr[i].meetMinAng) {
          a1 = circleArr[i].totMinAng;
          a2 = circleArr[i].totHourAng;

          if (circleArr[i].totMinAng<circleArr[i].meetMinAng) {
            a1 = 12;
          } else {
            a1 = 0;
          }
          if (circleArr[i].totHourAng<circleArr[i].meetHourAng) {
            a2 = 5;
          } else {
            a2 = 0;
          }
    
          circleArr[i].setAng(a2, a1);
          cont = true;
        } else {
          circleArr[i].exactMatch();
        }
      }

      await Future.delayed(const Duration(milliseconds: 50));
      notifyListeners();
    }
  }
  
  factory Clock() {
    return _instance;
  }
}

class MyCirclePainter extends CustomPainter {
  MyCirclePainter(): super(repaint: Clock());

  @override
  void paint(Canvas canvas, Size size) {
    Clock clock = Clock();
  
    final paintCircleInactive = Paint()
      ..color = Color.fromRGBO(212, 212, 212, 1.0)
      ..style = PaintingStyle.fill;

    final paintCircleActive = Paint()
      ..color = Color.fromRGBO(212, 212, 212, 1.0)
      ..style = PaintingStyle.fill;

    final paintHandInactive = Paint()
          ..color = Colors.black // Set the color of the line
          ..strokeWidth = 4 // Set the thickness of the line
          ..strokeCap = StrokeCap.round;

    final paintHandActive = Paint()
          ..color = Colors.black
          ..strokeWidth = 7
          ..strokeCap = StrokeCap.round;

    for (int i=0; i<clock.circles; i++) {
      Circle cir = clock.circleArr[i];
      var center = Offset(cir.posX, cir.posY);
      var pt1 = Offset(cir.hourHandStX, cir.hourHandStY);
      var pt2 = Offset(cir.hourHandEdX, cir.hourHandEdY);

      var pt3 = Offset(cir.minHandStX, cir.minHandStY);
      var pt4 = Offset(cir.minHandEdX, cir.minHandEdY);

      if (clock.circleArr[i].isActive) {
        canvas.drawCircle(center, clock.circleRadius, paintCircleActive);
        canvas.drawLine(pt1, pt2, paintHandActive);
        canvas.drawLine(pt3, pt4, paintHandActive);
      } else {
        canvas.drawCircle(center, clock.circleRadius, paintCircleInactive);
        canvas.drawLine(pt1, pt2, paintHandInactive);
        canvas.drawLine(pt3, pt4, paintHandInactive);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}