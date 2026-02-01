class Excuse {
  final String text;
  final String imagePath;
  final String actionText; // Textul de pe butonul special
  final String url;        // Link-ul către site
  bool isFavorite;

  Excuse({
    required this.text, 
    required this.imagePath, 
    required this.actionText,
    required this.url,
    this.isFavorite = false
  });
}