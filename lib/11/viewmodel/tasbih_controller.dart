import 'package:get/get.dart';

class TasbihController extends GetxController {
  // Variabel reaktif
  var counter = 0.0.obs;
  var progress = 0.0.obs;

  // Batas maksimum dzikir
  final double maxCount = 33;

  void incrementCounter() {
    if (counter.value < maxCount) {
      counter.value++;
      // Menghitung persentase progress
      progress.value = (counter.value / maxCount) * 100;
    }
  }

  void resetCounter() {
    counter.value = 0;
    progress.value = 0;
  }
}