import Route from '@ember/routing/route';
import { service } from '@ember/service';
import { getAllRentals } from 'super-rentals/builders/rentals';

export default class IndexRoute extends Route {
  @service store;

  async model() {
    const { content } = await this.store.request(getAllRentals());
    return content.data;
  }
}
