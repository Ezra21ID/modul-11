import 'package:flutter/material.dart';
import 'package:get/get.dart';
// Sesuaikan import ini dengan lokasi file controller Anda
import '../viewmodel/tasbih_controller.dart';

class Home extends StatelessWidget {
  Home({super.key});

  // Inisialisasi Controller [cite: 126]
  final TasbihController controller = Get.put(TasbihController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 119, 210, 145),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Menampilkan nilai Counter dengan Obx [cite: 128]
              Obx(
                    () => Text(
                  '${controller.counter.value.round()}',
                  style: const TextStyle(fontSize: 150), // Ukuran font disesuaikan agar rapi
                ),
              ),

              // Menampilkan Progress Bar dengan Obx [cite: 128]
              Obx(
                    () => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: LinearProgressIndicator(
                    value: controller.progress.value / 100, // Konversi persen ke 0.0 - 1.0
                    backgroundColor: Colors.white54,
                    color: Colors.amberAccent.shade400,
                    minHeight: 15,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 75),

              // Tombol Fingerprint untuk menambah counter [cite: 132-144]
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(50)),
                child: InkWell(
                  onTap: controller.incrementCounter, // Hubungkan ke method increment
                  child: Container(
                    decoration: const BoxDecoration(color: Colors.white),
                    padding: const EdgeInsets.all(30),
                    child: const Icon(
                      Icons.fingerprint,
                      size: 100,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // Tombol Reset [cite: 151-158]
      floatingActionButton: FloatingActionButton(
        onPressed: controller.resetCounter, // Hubungkan ke method reset
        backgroundColor: Colors.white,
        child: const Icon(
          Icons.refresh_outlined,
          color: Colors.black,
        ),
      ),
    );
  }
}