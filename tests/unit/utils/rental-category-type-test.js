import { rentalCategoryType } from 'super-rentals/utils/rental-category-type';
import { module, test } from 'qunit';

module('Unit | Utility | rental-category-type', function () {
  test('it groups rentals by their category', function (assert) {
    assert.strictEqual(
      rentalCategoryType({ category: 'Estate' }),
      'Standalone',
    );
    assert.strictEqual(rentalCategoryType({ category: 'Condo' }), 'Community');
    assert.strictEqual(
      rentalCategoryType({ category: 'Townhouse' }),
      'Community',
    );
    assert.strictEqual(
      rentalCategoryType({ category: 'Apartment' }),
      'Community',
    );
  });
});
