import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'dart:io'; // Penting: Import ini untuk mendeteksi Android/iOS

class ApiConfig {
  static String get baseUrl {
    // 1. Prioritas: Cek file .env (jika ada)
    if (dotenv.env['API_BASE_URL'] != null && dotenv.env['API_BASE_URL']!.isNotEmpty) {
      return dotenv.env['API_BASE_URL']!;
    }

    // 2. Setup Nama Folder Server
    // Pastikan folder PHP Anda bernama 'servershop_rahmat' di dalam htdocs
    const String folderName = 'servershop_rahmat'; 

    // 3. Logika Otomatis IP Address
    if (Platform.isAndroid) {
      // Khusus Emulator Android: 10.0.2.2 adalah alias untuk localhost laptop
      return 'http://10.0.2.2/$folderName';
    } else if (Platform.isIOS) {
      // Simulator iOS bisa mengakses localhost via 127.0.0.1
      return 'http://127.0.0.1/$folderName';
    } else {
      // Fallback untuk Windows/Mac/Web
      return 'http://localhost/$folderName';
    }
    
  }
  
  static String get apiKey => dotenv.env['API_KEY'] ?? '';
}