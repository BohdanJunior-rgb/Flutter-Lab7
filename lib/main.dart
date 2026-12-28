import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

// Головний Stateless віджет
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Лабораторна робота №7',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),
      ),
      home: const ConfiguratorScreen(),
    );
  }
}

// Stateful віджет для зміни параметрів контейнера
class ConfiguratorScreen extends StatefulWidget {
  const ConfiguratorScreen({super.key});

  @override
  State<ConfiguratorScreen> createState() =>
      _ConfiguratorScreenState();
}

class _ConfiguratorScreenState
    extends State<ConfiguratorScreen> {

  double width = 150;
  double height = 150;
  double radius = 30;

  // Створення повзунка
  Widget buildSlider(
      String title,
      double value,
      double min,
      double max,
      ValueChanged<double> onChanged,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$title: ${value.toStringAsFixed(2)}',
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          activeColor: Colors.indigo,
          inactiveColor: Colors.indigo.shade100,
          onChanged: onChanged,
        ),
      ],
    );
  }

  // Скидання параметрів
  void resetValues() {
    setState(() {
      width = 150;
      height = 150;
      radius = 30;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF2FF),

      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Лабораторна робота №7',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              const Text(
                'Конфігуратор контейнера',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),

              const SizedBox(height: 20),

              // Панель керування
              Card(
                color: Colors.white,
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    children: [
                      // Зміна ширини
                      buildSlider(
                        'Ширина',
                        width,
                        20,
                        250,
                            (value) {
                          setState(() {
                            width = value;
                          });
                        },
                      ),

                      const SizedBox(height: 10),

                      // Зміна висоти
                      buildSlider(
                        'Висота',
                        height,
                        20,
                        250,
                            (value) {
                          setState(() {
                            height = value;
                          });
                        },
                      ),

                      const SizedBox(height: 10),

                      // Зміна радіуса кута
                      buildSlider(
                        'Радіус верхнього правого кута',
                        radius,
                        0,
                        150,
                            (value) {
                          setState(() {
                            radius = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Результат',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Червоний контейнер
              Container(
                width: width,
                height: height,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(radius),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Кнопка скидання
              ElevatedButton.icon(
                onPressed: resetValues,
                icon: const Icon(Icons.refresh),
                label: const Text(
                  'Скинути параметри',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 15,
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}