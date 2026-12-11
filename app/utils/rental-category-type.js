const COMMUNITY_CATEGORIES = ['Condo', 'Townhouse', 'Apartment'];

export function rentalCategoryType(rental) {
  if (COMMUNITY_CATEGORIES.includes(rental.category)) {
    return 'Community';
  } else {
    return 'Standalone';
  }
}
