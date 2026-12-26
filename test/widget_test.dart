import 'package:flutter_test/flutter_test.dart';
import 'package:meal_explorer/models/category.dart';

void main() {
  test('Category JSON parsing', () {
    final category = Category.fromJson({
      'idCategory': '1',
      'strCategory': 'Beef',
      'strCategoryThumb': 'image.jpg',
      'strCategoryDescription': 'Beef recipes',
    });

    expect(category.id, '1');
    expect(category.name, 'Beef');
    expect(category.image, 'image.jpg');
    expect(category.description, 'Beef recipes');
  });
}