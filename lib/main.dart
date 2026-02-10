import 'package:flutter/material.dart';

void main() => runApp(AppHotel());

class AppHotel extends StatelessWidget {
  const AppHotel({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AppHotel',
      home: Habitacion(),
    );
  }
}//fin clase AppHotel

class Habitacion extends StatefulWidget {
  const Habitacion({super.key});

  @override
  State<Habitacion> createState() => _HabitacionState();
}

class _HabitacionState extends State<Habitacion> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hotel Zapata'),
        backgroundColor: Colors.purpleAccent,
          actions: [
            Icon(Icons.bedroom_child),
            Icon(Icons.flight),
  ],
        centerTitle: true,
       ),
       
      drawer: Drawer(),
      body: Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Container(
        width: 280,
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFB71C1C), // Guinda claro (Material Red 900)
              Color(0xFF310000), // Guinda oscuro profundo
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Avatar con borde sutil para que resalte en el fondo oscuro
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white24, width: 3),
              ),
              child: const CircleAvatar(
                radius: 45,
                backgroundImage: NetworkImage(
                  'https://raw.githubusercontent.com/a23308051280743-sudo/IAmoviles_Act5_appBarCard/refs/heads/main/zapata.png',
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Diana Zapata',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'CLIENTE',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.7),
                fontWeight: FontWeight.w300,
                letterSpacing: 2.0,
              ),
            ),
          ],
        ),
      ),
    ],
  ),
),

    );
  }
}//fin de clase Habitacion