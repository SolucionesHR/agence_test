class Product {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final double price;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.price,
  });

  factory Product.fromMock(int index) {
    return Product(
      id: 'product_$index',
      title: 'Producto $index',
      description:
      'Esta es una descripción detallada del producto $index. Incluye características, especificaciones y beneficios.',
      imageUrl: 'https://picsum.photos/seed/product$index/300/300',
      price: 19.99 + (index * 5),
    );
  }
}