# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


# Create 10 authors
# each authors has to have 10 posts

ActiveRecord::Base.transaction do
  10.times do
    author = Author.create(
      name: Faker::Games::SuperMario.unique.character,
      email: Faker::Internet.email)

    puts "#{author.name} was added to the database"
  end

  Author.all.each do |author|
    10.times do
      Post.create(
        title: Faker::Book.unique.title,
        body: Faker::Lorem.sentence(word_count: 20),
        author: author
      )
    end
  end
end
