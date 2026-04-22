import 'dart:io';
import 'package:flutter/material.dart';

// IMPORTAR PANTALLAS
import 'login_screen.dart';
import 'screen_one.dart';
import 'screen_two.dart';
import 'screen_three.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CounterApp'),
        actions: [
          IconButton(
            onPressed: () {
              exit(0);
            },
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.blue),
              child: Image.asset('images/logo.png', fit: BoxFit.contain),
            ),

            ListTile(
              leading: const Icon(Icons.login),
              title: const Text('Login'),
              onTap: () {
                Navigator.pushNamed(context, '/login');
              },
            ),

            ListTile(
              leading: const Icon(Icons.looks_one),
              title: const Text('Pantalla 1'),
              onTap: () {
                Navigator.pushNamed(context, '/screen1');
              },
            ),

            ListTile(
              leading: const Icon(Icons.looks_two),
              title: const Text('Pantalla 2'),
              onTap: () {
                Navigator.pushNamed(context, '/screen2');
              },
            ),

            ListTile(
              leading: const Icon(Icons.looks_3),
              title: const Text('Pantalla 3'),
              onTap: () {
                Navigator.pushNamed(context, '/screen3');
              },
            ),
          ],
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$counter',
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            Text(
              'Click${counter == 1 ? '' : 's'}',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),

      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          _CustomButton(
            icon: Icons.refresh_outlined,
            nombre: 'Reset',
            onpressed: () {
              setState(() {
                counter = 0;
              });
            },
          ),
          const SizedBox(height: 10),
          _CustomButton(
            icon: Icons.plus_one_outlined,
            nombre: 'Aumentar',
            onpressed: () {
              setState(() {
                counter++;
              });
            },
          ),
          const SizedBox(height: 10),
          _CustomButton(
            icon: Icons.exposure_minus_1_rounded,
            nombre: 'Disminuir',
            onpressed: () {
              setState(() {
                if (counter > 0) counter--;
              });
            },
          ),
        ],
      ),
    );
  }
}

class _CustomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onpressed;
  final String nombre;

  const _CustomButton({
    required this.icon,
    this.onpressed,
    required this.nombre,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 10,
      tooltip: nombre,
      onPressed: onpressed,
      child: Icon(icon),
    );
  }
}
