import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          'Login Screen',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // Menambahkan scroll ke dalam aplikasi
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 30,
          ), // Agar tidak mepet pinggir layar
          child: Center(
            child: Column(
              children: [
                // Biar logo biar agak ke tengah
                SizedBox(height: MediaQuery.of(context).size.height * 0.2),

                const FlutterLogo(size: 100),

                const SizedBox(height: 50), // Kasih jarak antara logo dan form
                // --- FIELD EMAIL ---
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Email',
                    hintText: 'Email',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        30.0,
                      ), // Pinggiran bulat
                    ),
                    prefixIcon: const Icon(Icons.email),
                  ),
                ),

                const SizedBox(height: 10), // Jarak antar field
                // --- FIELD PASSWORD ---
                TextFormField(
                  obscureText: true, // Biar tulisan password jadi titik
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'Enter your password',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        30.0,
                      ), // Pinggiran bulat
                    ),
                    prefixIcon: const Icon(Icons.lock),
                  ),
                ),

                const SizedBox(height: 25),

                // --- TOMBOL LOGIN ---
                ElevatedButton(
                  onPressed: () {
                    // Ntar logika login masuk sini
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue, // Warna tombol biru
                    foregroundColor: Colors.white, // Warna teks putih
                    minimumSize: const Size.fromHeight(
                      50,
                    ), // Ngatur lebar dan tinggi tombol
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        30.0,
                      ), // Bikin tombol bulat
                    ),
                  ),
                  child: const Text('Log In', style: TextStyle(fontSize: 16)),
                ),

                const SizedBox(height: 10),

                // --- TEKS FORGOT PASSWORD ---
                TextButton(
                  onPressed: () {
                    // Ntar logika forgot password masuk sini
                  },
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
