import Jumbo from 'super-rentals/components/jumbo';
import RentalImage from 'super-rentals/components/rental/image';
import Map from 'super-rentals/components/map';
import ShareButton from 'super-rentals/components/share-button';
import { rentalCategoryType } from 'super-rentals/utils/rental-category-type';

<template>
  <Jumbo>
    <h2>{{@rental.title}}</h2>
    <p>Nice find! This looks like a nice place to stay near {{@rental.city}}.</p>
    <ShareButton
      @text="Check out {{@rental.title}} on Super Rentals!"
      @hashtags="vacation,travel,authentic,blessed,superrentals"
      @via="emberjs"
    >
      Share on Twitter
    </ShareButton>
  </Jumbo>

  <article class="rental detailed">
    <RentalImage
      src={{@rental.image}}
      alt="A picture of {{@rental.title}}"
    />

    <div class="details">
      <h3>About {{@rental.title}}</h3>

      <div class="detail owner">
        <span>Owner:</span> {{@rental.owner}}
      </div>
      <div class="detail type">
        <span>Type:</span> {{rentalCategoryType @rental}} – {{@rental.category}}
      </div>
      <div class="detail location">
        <span>Location:</span> {{@rental.city}}
      </div>
      <div class="detail bedrooms">
        <span>Number of bedrooms:</span> {{@rental.bedrooms}}
      </div>
      <div class="detail description">
        <p>{{@rental.description}}</p>
      </div>
    </div>

    <Map
      @lat={{@rental.location.lat}}
      @lng={{@rental.location.lng}}
      @zoom="12"
      @width="894"
      @height="600"
      alt="A map of {{@rental.title}}"
      class="large"
    />
  </article>
</template>
