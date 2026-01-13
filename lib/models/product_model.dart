class Product {
  final String name;
  final String price;

  Product({required this.name, required this.price});
}

// Data dummy untuk testing
final List<Product> dummyProducts = [
  Product(name: "MacBook Pro", price: "Rp 25.000.000"),
  Product(name: "iPhone 15", price: "Rp 15.000.000"),
  Product(name: "Apple Watch", price: "Rp 5.000.000"),
  Product(name: "AirPods Pro", price: "Rp 3.500.000"),
];