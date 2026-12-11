import { useRecommendedStore } from '@warp-drive/core';
import { JSONAPICache } from '@warp-drive/json-api';
import { RentalSchema } from 'super-rentals/schemas/rental';

const Store = useRecommendedStore({
  cache: JSONAPICache,
  schemas: [RentalSchema],
});

export default Store;
