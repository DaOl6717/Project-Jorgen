import 'package:flutter/material.dart';
import 'package:jorgen_dashboard/core/logging/logging.dart';
import 'package:jorgen_dashboard/features/dashboard/features/speedometer/widgets/speedometer.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  double drawerHeight = 200;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    const double minHeight = 200;

    final bool drawerOpen = drawerHeight > screenHeight * 0.6;

    return Scaffold(
      body: Stack(
        children: [
          // Dashboard layer (behind drawer)
          ClipPath(
            clipper: DashboardClipper(),
            child: Container(
              color: Colors.white,
              child: const Center(child: Speedometer()),
            ),
          ),

          // Draggable drawer layer
          Align(
            alignment: Alignment.bottomCenter,
            child: GestureDetector(
              onVerticalDragUpdate: (details) {
                setState(() {
                  drawerHeight -= details.delta.dy;

                  drawerHeight = drawerHeight.clamp(minHeight, screenHeight);
                });
              },
              onVerticalDragEnd: (_) {
                setState(() {
                  if (drawerHeight > screenHeight * 0.5) {
                    drawerHeight = screenHeight;
                  } else {
                    drawerHeight = minHeight;
                  }
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOut,
                width: double.infinity,
                height: drawerHeight,
                decoration: const BoxDecoration(color: Colors.black),
                child: SafeArea(
                  child: Stack(
                    children: [
                      // Drag handle
                      Positioned(
                        top: 12,
                        left: 0,
                        right: 0,
                        child: Center(
                          child: Container(
                            width: 60,
                            height: 6,
                            decoration: BoxDecoration(
                              color: Colors.white30,
                              borderRadius: BorderRadius.circular(99),
                            ),
                          ),
                        ),
                      ),

                      // App drawer
                      AnimatedOpacity(
                        duration: const Duration(milliseconds: 200),
                        opacity: drawerOpen ? 1 : 0,
                        child: IgnorePointer(
                          ignoring: !drawerOpen,
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: 60,
                              left: 20,
                              right: 20,
                              bottom: 20,
                            ),
                            child: GridView.count(
                              crossAxisCount: 4,
                              crossAxisSpacing: 20,
                              mainAxisSpacing: 20,
                              children: List.generate(
                                16,
                                (index) => DockButton(
                                  imagePath:
                                      'lib/assets/icons/big_poo_icon.png',
                                  label: 'App ${index + 1}',
                                  onPressed: () {
                                    dPrint('App ${index + 1} pressed');
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Dock
                      AnimatedOpacity(
                        duration: const Duration(milliseconds: 150),
                        opacity: drawerOpen ? 0 : 1,
                        child: IgnorePointer(
                          ignoring: drawerOpen,
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 20,
                                right: 20,
                                bottom: 40,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  DockButton(
                                    imagePath:
                                        'lib/assets/icons/big_poo_icon.png',
                                    label: 'F1',
                                    onPressed: () {
                                      dPrint('F1');
                                    },
                                  ),
                                  DockButton(
                                    imagePath:
                                        'lib/assets/icons/big_poo_icon.png',
                                    label: 'F2',
                                    onPressed: () {
                                      dPrint('F2');
                                    },
                                  ),
                                  DockButton(
                                    imagePath:
                                        'lib/assets/icons/big_poo_icon.png',
                                    label: 'Apps',
                                    onPressed: () {
                                      setState(() {
                                        drawerHeight = screenHeight;
                                      });
                                    },
                                  ),
                                  DockButton(
                                    imagePath:
                                        'lib/assets/icons/big_poo_icon.png',
                                    label: 'F4',
                                    onPressed: () {
                                      dPrint('F4');
                                    },
                                  ),
                                  DockButton(
                                    imagePath:
                                        'lib/assets/icons/big_poo_icon.png',
                                    label: 'F5',
                                    onPressed: () {
                                      dPrint('F5');
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DashboardClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.lineTo(0, size.height - 90);

    path.quadraticBezierTo(0, size.height, 80, size.height);

    path.lineTo(size.width - 80, size.height);

    path.quadraticBezierTo(
      size.width,
      size.height,
      size.width,
      size.height - 90,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class DockButton extends StatelessWidget {
  final String imagePath;
  final String label;
  final VoidCallback onPressed;

  const DockButton({
    super.key,
    required this.imagePath,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.grey.shade900,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(imagePath, fit: BoxFit.contain),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
