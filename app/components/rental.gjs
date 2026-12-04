import RentalImage from 'super-rentals/components/rental/image';
import Map from 'super-rentals/components/map';
import { LinkTo } from '@ember/routing';
import { rentalCategoryType } from 'super-rentals/utils/rental-category-type';

<template>
  <article class="rental">
    <RentalImage
      src={{@rental.image}}
      alt="A picture of {{@rental.title}}"
    />
    <div class="details">
      <h3>
        <LinkTo @route="rental" @model={{@rental}}>
          {{@rental.title}}
        </LinkTo>
      </h3>
      <div class="detail owner">
        <span>Owner:</span> {{@rental.owner}}
      </div>
      <div class="detail type">
        <span>Type:</span> {{rentalCategoryType @rental}}
      </div>
      <div class="detail location">
        <span>Location:</span> {{@rental.city}}
      </div>
      <div class="detail bedrooms">
        <span>Number of bedrooms:</span> {{@rental.bedrooms}}
      </div>
    </div>
    <Map
      @lat={{@rental.location.lat}}
      @lng={{@rental.location.lng}}
      @zoom="9"
      @width="150"
      @height="150"
      role="img"
      aria-label="A map of {{@rental.title}}"
    />
  </article>
</template>
