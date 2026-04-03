FactoryBot.define do
  factory :article do
    title { Faker::Lorem.sentence(word_count: 5) }
    body { Faker::Lorem.paragraph(sentence_count: 10) }
    author { Faker::Name.name }
    published { false }

    trait :published do
      published { true }
      published_at { Time.current }
    end
  end
end
