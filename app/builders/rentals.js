/**
 * Gets all rental properties.
 *
 * - Endpoint: `GET /api/rentals.json`
 */
export function getAllRentals() {
  return { url: '/api/rentals.json' };
}

/**
 * Gets one rental property.
 *
 * - Endpoint: `GET /api/rentals/:id.json`
 *
 * @param {string} id the id of the rental property
 */
export function getRental(id) {
  return { url: `/api/rentals/${id}.json` };
}
