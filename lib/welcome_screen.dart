import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/background.jpg',
            fit: BoxFit.cover,
          ),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Text(
                    'Hands of Heritage',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          offset: Offset(2.0, 2.0),
                          blurRadius: 3.0,
                          color: Colors.black,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 40),
                DraggableButton(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DraggableButton extends StatefulWidget {
  @override
  _DraggableButtonState createState() => _DraggableButtonState();
}

class _DraggableButtonState extends State<DraggableButton> {
  bool _isActivated = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: (details) {
        setState(() {
          _isActivated = false;
        });
      },
      onPanUpdate: (details) {
        setState(() {
          _isActivated = details.localPosition.dx > 0 && details.localPosition.dx < 200;
        });
      },
      onPanEnd: (details) {
        if (_isActivated) {

          Navigator.pushNamed(context, '/login');
        }
        setState(() {
          _isActivated = false;
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
        margin: EdgeInsets.only(top: 40.0),
        width: _isActivated ? 70 : 60,
        height: 60,
        decoration: BoxDecoration(
          color: _isActivated ? Colors.brown : Colors.white,
          border: Border.all(color: Colors.black),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            _isActivated ? 'Go' : 'Go',
            style: TextStyle(
              color: _isActivated ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
      ),
    );
  }
}
