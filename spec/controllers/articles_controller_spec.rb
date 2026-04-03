require 'rails_helper'

RSpec.describe ArticlesController, type: :controller do
  let(:valid_attributes) do
    {
      title: 'Test Article Title',
      body: 'This is a test article body with enough content',
      author: 'Test Author'
    }
  end

  let(:invalid_attributes) do
    {
      title: '',
      body: '',
      author: ''
    }
  end

  describe 'GET #index' do
    it 'returns a success response' do
      create(:article)
      get :index
      expect(response).to be_successful
    end

    it 'returns all articles' do
      articles = create_list(:article, 3)
      get :index
      expect(JSON.parse(response.body).size).to eq(3)
    end
  end

  describe 'GET #show' do
    let(:article) { create(:article) }

    it 'returns a success response' do
      get :show, params: { id: article.to_param }
      expect(response).to be_successful
    end

    it 'returns the article' do
      get :show, params: { id: article.to_param }
      expect(JSON.parse(response.body)['id']).to eq(article.id)
    end
  end

  describe 'POST #create' do
    context 'with valid params' do
      it 'creates a new Article' do
        expect {
          post :create, params: { article: valid_attributes }
        }.to change(Article, :count).by(1)
      end

      it 'returns a created status' do
        post :create, params: { article: valid_attributes }
        expect(response).to have_http_status(:created)
      end
    end

    context 'with invalid params' do
      it 'does not create a new Article' do
        expect {
          post :create, params: { article: invalid_attributes }
        }.to change(Article, :count).by(0)
      end

      it 'returns an unprocessable entity status' do
        post :create, params: { article: invalid_attributes }
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe 'PUT #update' do
    let(:article) { create(:article) }
    let(:new_attributes) do
      {
        title: 'Updated Title'
      }
    end

    context 'with valid params' do
      it 'updates the requested article' do
        put :update, params: { id: article.to_param, article: new_attributes }
        article.reload
        expect(article.title).to eq('Updated Title')
      end

      it 'returns a success response' do
        put :update, params: { id: article.to_param, article: new_attributes }
        expect(response).to be_successful
      end
    end

    context 'with invalid params' do
      it 'returns an unprocessable entity status' do
        put :update, params: { id: article.to_param, article: invalid_attributes }
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe 'DELETE #destroy' do
    let!(:article) { create(:article) }

    it 'destroys the requested article' do
      expect {
        delete :destroy, params: { id: article.to_param }
      }.to change(Article, :count).by(-1)
    end

    it 'returns a no content status' do
      delete :destroy, params: { id: article.to_param }
      expect(response).to have_http_status(:no_content)
    end
  end
end
