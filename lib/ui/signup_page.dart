// Import for debugPrint
import 'package:flutter/material.dart';
import 'package:localeventsapp/styleguide.dart'; // Assuming your styles are here

class SignupPage extends StatefulWidget {
  const SignupPage({Key? key}) : super(key: key);

  @override
  // Changed to public state class
  SignupPageState createState() => SignupPageState();
}

// Changed to public state class
class SignupPageState extends State<SignupPage> {
  // Add controllers for the new fields
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  // Basic validation logic (can be expanded later)
  void _signUp() {
    // Basic validation example:
    if (_nameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _passwordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }
    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match')),
      );
      return;
    }

    // --- Placeholder for actual sign-up logic ---
    // In a real app, you would:
    // 1. Show a loading indicator
    // 2. Call your backend/authentication service (e.g., Firebase Auth)
    // 3. Handle success or failure
    // For now, we'll simulate success and navigate back:
    // IMPORTANT CHANGE: Replaced print with debugPrint
    debugPrint(
        "Simulating sign up for: Name: ${_nameController.text}, Email: ${_emailController.text}");
    // --- End placeholder ---

    // If validation passes (in a real app, you'd wait for API response before this)
    Navigator.of(context).pop(); // Go back to login page
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Registration Successful! Please Login.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor, // Red AppBar
        title: const Text("Create Account"),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white), // White back arrow
        titleTextStyle:
            categoryTextStyle.copyWith(fontSize: 20), // Use existing style
      ),
      body: Center(
        child: SingleChildScrollView(
          // Added SingleChildScrollView to prevent overflow
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                "Sign Up Here",
                style: whiteHeadingTextStyle.copyWith(
                  color: Theme.of(context).primaryColor, // Red heading
                  fontSize: 32,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              // Full Name Field
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  hintText: 'Full Name',
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: Icon(Icons.person, color: Colors.grey[600]),
                ),
              ),
              const SizedBox(height: 20),
              // Email Field
              TextField(
                controller: _emailController,
                keyboardType:
                    TextInputType.emailAddress, // Set keyboard type for email
                decoration: InputDecoration(
                  hintText: 'Email',
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: Icon(Icons.email, color: Colors.grey[600]),
                ),
              ),
              const SizedBox(height: 20),
              // Password Field
              TextField(
                controller: _passwordController,
                obscureText: true, // Hide password text
                decoration: InputDecoration(
                  hintText: 'Password',
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: Icon(Icons.lock, color: Colors.grey[600]),
                ),
              ),
              const SizedBox(height: 20),
              // Confirm Password Field
              TextField(
                controller: _confirmPasswordController,
                obscureText: true, // Hide password text
                decoration: InputDecoration(
                  hintText: 'Confirm Password',
                  filled: true,
                  fillColor: Colors.grey[200],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: Icon(Icons.lock_outline, color: Colors.grey[600]),
                ),
              ),
              const SizedBox(height: 40),
              // Sign Up Button
              ElevatedButton(
                onPressed: _signUp, // Call the sign-up function
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor, // Red button
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                child: Text(
                  'SIGN UP',
                  style: categoryTextStyle.copyWith(fontSize: 16), // White text
                ),
              ),
              const SizedBox(height: 20),
              // Back to Login Button
              TextButton(
                onPressed: () {
                  Navigator.of(context)
                      .pop(); // Go back to the previous screen (Login Page)
                },
                child: Text(
                  "Already have an account? Login",
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
