class Urls {
  static const String _baseUrl = 'https://crud.teamrabbil.com/api/v1';

  static const String getProductsUrl = '$_baseUrl/ReadProduct';
  static String deleteProductsUrl(String id) =>
      '$_baseUrl/DeleteProduct/$id';
}