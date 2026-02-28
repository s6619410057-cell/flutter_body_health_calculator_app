import 'package:flutter/material.dart';
import 'package:flutter_body_health_calculator_app/view/about_Ui.dart';
import 'package:flutter_body_health_calculator_app/view/bmi_Ui.dart';
import 'package:flutter_body_health_calculator_app/view/bmr_Ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class HomeUi extends StatefulWidget {
  const HomeUi({super.key});

  @override
  State<HomeUi> createState() => _HomeUiState();
}

class _HomeUiState extends State<HomeUi> {
  static const Color brandColor = Color(0xFFDB3500);

  int currentIndexStatus = 1;
  List<Widget> showBody = [BmiUi(), AboutUi(), BmrUi()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: brandColor,
        title: Text(
          'Body Health Calculator',
          style: TextStyle(
            color: Colors.white,
            fontSize: MediaQuery.of(context).size.height * 0.025,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            currentIndexStatus = value;
          });
        },
        currentIndex: currentIndexStatus,
        selectedItemColor: brandColor,
        items: [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.person_3,
            ),
            label: 'BMI',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home,
            ),
            label: 'About',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              FontAwesomeIcons.personBooth,
            ),
            label: 'BMR',
          ),
        ],
      ),
      body: showBody[currentIndexStatus],
    );
  }
}
