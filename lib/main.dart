import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true, // خليها true للتجربة، false لو عايز تغلقها
      builder: (context) => PointsCounter(),
    ),
  );
}

class PointsCounter extends StatefulWidget {
  @override
  State<PointsCounter> createState() => _PointsCounterState();
}

class _PointsCounterState extends State<PointsCounter> {
  int teamAPoints = 0;
  int teamBPoints = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true, // مهم لDevice Preview
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.orange,
          title: Text('Points Counter'),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Team A
                Column(
                  children: [
                    Text(
                      'Team A',
                      style: TextStyle(color: Colors.white, fontSize: 32),
                    ),
                    Text(
                      '$teamAPoints',
                      style: TextStyle(color: Colors.white, fontSize: 150),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(150, 50),
                        backgroundColor: Colors.orange,
                      ),
                      onPressed: () => setState(() => teamAPoints += 1),
                      child: Text('Add 1 Point', style: TextStyle(color: Colors.black, fontSize: 18)),
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(150, 50),
                        backgroundColor: Colors.orange,
                      ),
                      onPressed: () => setState(() => teamAPoints += 2),
                      child: Text('Add 2 Points', style: TextStyle(color: Colors.black, fontSize: 18)),
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(150, 50),
                        backgroundColor: Colors.orange,
                      ),
                      onPressed: () => setState(() => teamAPoints += 3),
                      child: Text('Add 3 Points', style: TextStyle(color: Colors.black, fontSize: 18)),
                    ),
                  ],
                ),
                SizedBox(
                  height: 350,
                  child: VerticalDivider(color: Colors.grey, thickness: 1),
                ),
                // Team B
                Column(
                  children: [
                    Text(
                      'Team B',
                      style: TextStyle(color: Colors.white, fontSize: 32),
                    ),
                    Text(
                      '$teamBPoints',
                      style: TextStyle(color: Colors.white, fontSize: 150),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(150, 50),
                        backgroundColor: Colors.orange,
                      ),
                      onPressed: () => setState(() => teamBPoints += 1),
                      child: Text('Add 1 Point', style: TextStyle(color: Colors.black, fontSize: 18)),
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(150, 50),
                        backgroundColor: Colors.orange,
                      ),
                      onPressed: () => setState(() => teamBPoints += 2),
                      child: Text('Add 2 Points', style: TextStyle(color: Colors.black, fontSize: 18)),
                    ),
                    SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(150, 50),
                        backgroundColor: Colors.orange,
                      ),
                      onPressed: () => setState(() => teamBPoints += 3),
                      child: Text('Add 3 Points', style: TextStyle(color: Colors.black, fontSize: 18)),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 64),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(150, 50),
                backgroundColor: Color.fromARGB(255, 253, 101, 0),
              ),
              onPressed: () => setState(() {
                teamAPoints = 0;
                teamBPoints = 0;
              }),
              child: Text('Reset', style: TextStyle(color: Colors.black, fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}
