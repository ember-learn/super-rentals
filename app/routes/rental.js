import Route from '@ember/routing/route';
import { service } from '@ember/service';
import { getRental } from 'super-rentals/builders/rentals';

export default class RentalRoute extends Route {
  @service store;

  async model(params) {
    const { content } = await this.store.request(getRental(params.rental_id));
    return content.data;
  }
}
