# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Sample data for development
if Rails.env.development?
  puts "Creating sample articles..."
  
  10.times do
    Article.create!(
      title: Faker::Lorem.sentence(word_count: 5),
      body: Faker::Lorem.paragraph(sentence_count: 10),
      author: Faker::Name.name,
      published: [true, false].sample
    )
  end
  
  puts "Created #{Article.count} articles"
end
