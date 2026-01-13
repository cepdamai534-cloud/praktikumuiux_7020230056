import 'package:flutter/material.dart';
import '../models/product_model.dart'; // Import model untuk mengambil tipe data Product
// Pastikan Anda sudah membuat file product_detail_screen.dart sebelum menjalankan navigasi ini
// import '../screen/product_detail_screen.dart'; 

class ProductCard extends StatelessWidget {
  final Product product; // Variabel product yang diwajibkan

  const ProductCard({
    super.key,
    required this.product, // Wajibkan data product saat widget dipanggil
  });

  @override
  Widget build(BuildContext context) {
    // Membungkus Container dengan InkWell untuk fitur navigasi
    return InkWell(
      onTap: () {
        // Navigasi ke halaman detail saat kartu diklik
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => ProductDetailScreen(product: product),
        //   ),
        // );
        
        // Catatan: Jika ProductDetailScreen belum dibuat, 
        // Anda bisa menggunakan SnackBar sementara untuk testing:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Membuka detail: ${product.name}")),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 5),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bagian Gambar
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                ),
                child: const Center(
                  child: Icon(Icons.image, size: 50, color: Colors.grey),
                ),
              ),
            ),
            // Bagian Teks
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name, // Ambil nama dari model
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    product.price, // Ambil harga dari model
                    style: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}