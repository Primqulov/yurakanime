import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const AnimationMenuPage(),
    );
  }
}

class AnimationMenuPage extends StatelessWidget {
  const AnimationMenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pages = [
      const BuiltInImplicitPage(),
      const CustomImplicitPage(),
      const BuiltInExplicitPage(),
      const CustomExplicitPage(),
    ];

    final titles = [
      '1. Build-In Implicit',
      '2. Custom Implicit',
      '3. Build-In Explicit',
      '4. Custom Explicit',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Heart Pulse Animations'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: pages.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => pages[index],
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(titles[index]),
              ),
            ),
          );
        },
      ),
    );
  }
}

Widget buildHeart(double size) {
  return Image.asset(
    'assets/yurak.png',
    width: size,
    height: size,
  );
}

class BuiltInImplicitPage extends StatefulWidget {
  const BuiltInImplicitPage({super.key});

  @override
  State<BuiltInImplicitPage> createState() => _BuiltInImplicitPageState();
}

class _BuiltInImplicitPageState extends State<BuiltInImplicitPage> {
  double size = 120;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Build-In Implicit'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            size = size == 120 ? 180 : 120;
          });
        },
        child: const Icon(Icons.favorite),
      ),
      body: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
          width: size,
          height: size,
          child: buildHeart(size),
        ),
      ),
    );
  }
}

class CustomImplicitPage extends StatefulWidget {
  const CustomImplicitPage({super.key});

  @override
  State<CustomImplicitPage> createState() => _CustomImplicitPageState();
}

class _CustomImplicitPageState extends State<CustomImplicitPage> {
  bool isBig = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Implicit'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            isBig = !isBig;
          });
        },
        child: const Icon(Icons.favorite),
      ),
      body: Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween<double>(
            begin: isBig ? 120 : 180,
            end: isBig ? 180 : 120,
          ),
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
          builder: (context, value, child) {
            return SizedBox(
              width: value,
              height: value,
              child: buildHeart(value),
            );
          },
        ),
      ),
    );
  }
}

class BuiltInExplicitPage extends StatefulWidget {
  const BuiltInExplicitPage({super.key});

  @override
  State<BuiltInExplicitPage> createState() => _BuiltInExplicitPageState();
}

class _BuiltInExplicitPageState extends State<BuiltInExplicitPage>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    animation = Tween<double>(
      begin: 0.8,
      end: 1.3,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ),
    );

    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        controller.reverse();
      } else if (status == AnimationStatus.dismissed) {
        controller.forward();
      }
    });

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Build-In Explicit'),
      ),
      body: Center(
        child: ScaleTransition(
          scale: animation,
          child: buildHeart(150),
        ),
      ),
    );
  }
}

class CustomExplicitPage extends StatefulWidget {
  const CustomExplicitPage({super.key});

  @override
  State<CustomExplicitPage> createState() => _CustomExplicitPageState();
}

class _CustomExplicitPageState extends State<CustomExplicitPage>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    animation = Tween<double>(
      begin: 120,
      end: 190,
    ).animate(
      CurvedAnimation(
        parent: controller,
        curve: Curves.easeInOut,
      ),
    );

    controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        controller.reverse();
      } else if (status == AnimationStatus.dismissed) {
        controller.forward();
      }
    });

    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Explicit'),
      ),
      body: Center(
        child: AnimatedBuilder(
          animation: animation,
          builder: (context, child) {
            return SizedBox(
              width: animation.value,
              height: animation.value,
              child: buildHeart(animation.value),
            );
          },
        ),
      ),
    );
  }
}