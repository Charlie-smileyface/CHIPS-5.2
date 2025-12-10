class Movie < ApplicationRecord
  def self.all_ratings
    # Return all distinct ratings from the database, sorted
    # This ensures we get ratings that actually exist in the database
    Movie.distinct.pluck(:rating).compact.sort
  end

  def self.with_ratings(ratings_list)
    # if ratings_list is an array such as ['G', 'PG', 'R'], retrieve all
    # movies with those ratings
    # if ratings_list is nil or empty, retrieve ALL movies
    if ratings_list.present?
      # Case-insensitive matching
      Movie.where(rating: ratings_list)
    else
      Movie.all
    end
  end
end
