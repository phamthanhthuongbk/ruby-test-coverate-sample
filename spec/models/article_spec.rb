require 'rails_helper'

RSpec.describe Article, type: :model do
  describe 'validations' do
    it { should validate_presence_of(:title) }
    it { should validate_presence_of(:body) }
    it { should validate_presence_of(:author) }
    
    it { should validate_length_of(:title).is_at_least(5).is_at_most(100) }
    it { should validate_length_of(:body).is_at_least(10) }
  end

  describe 'scopes' do
    let!(:published_article) { create(:article, :published) }
    let!(:unpublished_article) { create(:article) }

    describe '.published' do
      it 'returns only published articles' do
        expect(Article.published).to include(published_article)
        expect(Article.published).not_to include(unpublished_article)
      end
    end

    describe '.recent' do
      it 'returns articles ordered by created_at desc' do
        expect(Article.recent.first).to eq(unpublished_article)
      end

      it 'limits to 10 articles' do
        create_list(:article, 15)
        expect(Article.recent.count).to eq(10)
      end
    end
  end

  describe '#publish!' do
    let(:article) { create(:article) }

    it 'sets published to true' do
      expect { article.publish! }.to change(article, :published).from(false).to(true)
    end

    it 'sets published_at to current time' do
      article.publish!
      expect(article.published_at).to be_within(1.second).of(Time.current)
    end
  end

  describe '#unpublish!' do
    let(:article) { create(:article, :published) }

    it 'sets published to false' do
      expect { article.unpublish! }.to change(article, :published).from(true).to(false)
    end

    it 'sets published_at to nil' do
      expect { article.unpublish! }.to change(article, :published_at).to(nil)
    end
  end

  describe '#word_count' do
    let(:article) { create(:article, body: 'This is a test article body') }

    it 'returns the number of words in the body' do
      expect(article.word_count).to eq(6)
    end

    context 'when body is empty' do
      let(:article) { build(:article, body: '') }

      it 'returns zero' do
        expect(article.word_count).to eq(0)
      end
    end
  end
end
