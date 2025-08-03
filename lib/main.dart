import 'package:flutter/material.dart';

void main() {
  runApp(const ThemedButtonsApp());
}

class ThemedButtonsApp extends StatefulWidget {
  const ThemedButtonsApp({Key? key}) : super(key: key);

  @override
  _ThemedButtonsAppState createState() => _ThemedButtonsAppState();
}

class _ThemedButtonsAppState extends State<ThemedButtonsApp> {
  ThemeMode _themeMode = ThemeMode.light;

  @override
  Widget build(BuildContext context) {
    final lightTheme = ThemeData(
      brightness: Brightness.light,
      primaryColor: Colors.yellowAccent,
      colorScheme: ColorScheme.light(
        primary: Colors.red,
        secondary: Colors.blue,
        background: Colors.white,
        surface: Colors.blueGrey,
      ),
      scaffoldBackgroundColor: Colors.white,
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
    final darkTheme = ThemeData(
      brightness: Brightness.dark,
      primaryColor: Colors.teal,
      colorScheme: ColorScheme.dark(
        primary: Colors.teal,
        secondary: Colors.deepOrange,
        background: Colors.grey[900],
      ),
      scaffoldBackgroundColor: Colors.grey[900],
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
    );
    return MaterialApp(
      title: 'Themed Buttons',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: _themeMode,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Themed Buttons'),
          actions: [
            Switch(
              value: _themeMode == ThemeMode.dark,
              onChanged: (bool isDark) {
                setState(() {
                  _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
                });
              },
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          child: const Text('first'),
        ),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(onPressed: () {}, child: const Text('first')),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(),
                child: const Text('second'),
              ),
              const SizedBox(height: 16),

              CircularProgressIndicator(),
            ],
          ),
        ),
      ),
    );
  }
}
