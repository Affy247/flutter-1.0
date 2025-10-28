import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// --- MAIN COLORS (Complementary & Cool Tones) ---
// 1. Main Background Color (Deep Indigo)
const Color _kBackground = Color(0xFF1A237E);
// 2. Accent/On-Click Color (Soft Gold/Amber)
const Color _kAccentPrimary = Color(0xFFFFC107);
// 3. Mini Card/Container Color (Muted Light Gray/Blue)
const Color _kContainerCard = Color(0xFFE0E0F0);
// Default text colors
const Color _kTextDark = Color(0xFF1A237E); // Deep Indigo text on light container
const Color _kTextLight = Colors.white; // White text on dark/accent backgrounds

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Set system UI colors for a seamless look
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: _kAccentPrimary,
      statusBarIconBrightness: Brightness.dark, // Dark icons for light Gold status bar
    ));

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Creative Login Hub: Build 2.0',
      theme: ThemeData(
        scaffoldBackgroundColor: _kBackground,
        colorScheme: ColorScheme.fromSeed(seedColor: _kAccentPrimary, brightness: Brightness.light),
        useMaterial3: true,
        fontFamily: 'Roboto',
        // Text Field Theme
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: _kContainerCard,
          labelStyle: const TextStyle(color: _kTextDark),
          hintStyle: TextStyle(color: _kTextDark.withOpacity(0.6)),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
        ),
        // Button Theme
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: _kAccentPrimary,
            foregroundColor: _kTextDark,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            elevation: 6,
          ),
        ),
      ),
      home: const CreativeLoginScreen(),
    );
  }
}

class CreativeLoginScreen extends StatelessWidget {
  const CreativeLoginScreen({super.key});

  // Personal message to self
  final String _consoleMessage = "Hey dear Affy, keep going, learning 'n' staying positive! ✨";

  // Image URL for design
  final String _imageUrl =
      'https://images.pexels.com/photos/1032650/pexels-photo-1032650.jpeg?auto=compress&cs=tinysrgb&w=600';

  void _handleLogin() {
    print('--- Action Triggered ---');
    print('Personal Message: $_consoleMessage');
    print('------------------------');
  }

  void _handleRegister() {
    print('Registration button pressed.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _kAccentPrimary,
        foregroundColor: _kTextDark,
        centerTitle: true,
        title: const Text(
          'Creative Login Hub: Build 2.0',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      // Use SingleChildScrollView to prevent overflow
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(28.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // --- Image Widget ---
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  _imageUrl,
                  height: 150,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 150,
                    color: Colors.grey.shade300,
                    child: const Center(child: Text("Image Load Error")),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // --- Styled Container for Content ---
              Container(
                padding: const EdgeInsets.all(24.0),
                decoration: BoxDecoration(
                  color: _kContainerCard,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: _kTextDark.withOpacity(0.4),
                      spreadRadius: 3,
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    // Welcome Message
                    const Text(
                      'Welcome to the Creative Hub!\nTime to design your destiny.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: _kTextDark,
                        height: 1.2,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // TextField 1 (Username)
                    const TextField(
                      style: TextStyle(color: _kTextDark),
                      decoration: InputDecoration(
                        labelText: 'Username or Email',
                        prefixIcon: Icon(Icons.person, color: _kAccentPrimary),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // TextField 2 (Password)
                    const TextField(
                      style: TextStyle(color: _kTextDark),
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: 'Password',
                        prefixIcon: Icon(Icons.lock, color: _kAccentPrimary),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // --- Row for Side-by-Side Buttons ---
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        // Registration Button (Outlined)
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _handleRegister,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: _kTextDark,
                              side: const BorderSide(color: _kTextDark, width: 2),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            child: const Text(
                              'Register',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),

                        const SizedBox(width: 15),

                        // Login Button (Elevated)
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _handleLogin,
                            child: const Text(
                              'Login',
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}