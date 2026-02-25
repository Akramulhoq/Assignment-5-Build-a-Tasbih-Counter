import 'package:flutter/material.dart';

void main() {
  runApp(const TasbihApp());
}

class TasbihApp extends StatelessWidget {
  const TasbihApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int counter = 46;
  bool isPlaying = false;

  void increment() {
    if (isPlaying) {
      setState(() {
        counter++;
      });
    }
  }

  void togglePlay() {
    setState(() {
      isPlaying = !isPlaying;
    });
  }

  void reset() {
    setState(() {
      counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F2F9),
      body: SafeArea(
        child: Column(
          children: [

            /// 🔹 Custom App Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Icon(Icons.arrow_back),
                  Text(
                    "Tasbih Counter",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600),
                  ),
                  Icon(Icons.notifications_none),
                ],
              ),
            ),

            const SizedBox(height: 10),

            /// 🔹 Main Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [

                    /// 🔥 Purple Card with Background Image
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        image: const DecorationImage(
                          image: AssetImage("assets/images/imag.png"),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: Colors.black.withOpacity(0.5),
                        ),
                        child: Column(
                          children: [

                            const SizedBox(height: 10),

                            /// Arabic Text
                            const Text(
                              "الله أكبر",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// Timer Box
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                "00:40",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                            ),

                            const SizedBox(height: 30),

                            const Text(
                              "Tasbih Counter",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                              ),
                            ),

                            const SizedBox(height: 10),

                            /// Counter Number
                            Text(
                              counter.toString().padLeft(3, '0'),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 20),

                            /// Custom Toggle
                            GestureDetector(
                              onTap: togglePlay,
                              child: Container(
                                width: 120,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Colors.white24,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: Stack(
                                  children: [
                                    AnimatedAlign(
                                      duration:
                                      const Duration(milliseconds: 300),
                                      alignment: isPlaying
                                          ? Alignment.centerRight
                                          : Alignment.centerLeft,
                                      child: Container(
                                        width: 50,
                                        height: 50,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 30),

                            /// Control Buttons
                            Row(
                              mainAxisAlignment:
                              MainAxisAlignment.spaceEvenly,
                              children: [

                                IconButton(
                                  onPressed: reset,
                                  icon: const Icon(Icons.refresh,
                                      color: Colors.white),
                                ),

                                ElevatedButton(
                                  onPressed: togglePlay,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: Colors.black,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                      BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Text(isPlaying ? "Stop" : "Play"),
                                ),

                                IconButton(
                                  onPressed: increment,
                                  icon: const Icon(Icons.pause,
                                      color: Colors.white),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    /// Add Theme
                    const Padding(
                      padding:
                      EdgeInsets.symmetric(horizontal: 20),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Add Theme",
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceEvenly,
                      children: [

                        Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            borderRadius:
                            BorderRadius.circular(20),
                            color: Colors.grey.shade400,
                          ),
                        ),

                        Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            borderRadius:
                            BorderRadius.circular(20),
                            color: Colors.blueGrey.shade200,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),

            /// Bottom Navigation
            Container(
              height: 70,
              decoration: const BoxDecoration(
                color: Color(0xFF764CA5),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
              ),
              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceEvenly,
                children: const [
                  Icon(Icons.home, color: Colors.white),
                  Icon(Icons.calendar_today,
                      color: Colors.white),
                  Icon(Icons.access_time,
                      color: Colors.white),
                  Icon(Icons.settings,
                      color: Colors.white),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}