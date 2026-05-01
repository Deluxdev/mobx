class Product {
  const Product({
    required this.image,
    required this.title,
    required this.price,
    required this.decimal,
    required this.discount,
    this.full = false,
  });

  final String image, title, price, decimal, discount;
  final bool full;
}

class FlashProduct {
  const FlashProduct(
    this.image,
    this.oldPrice,
    this.integer,
    this.decimal,
    this.discount,
  );

  final String image, oldPrice, integer, decimal, discount;
}
