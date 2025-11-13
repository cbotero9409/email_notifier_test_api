require 'rails_helper'

RSpec.describe EmailsController, type: :request do
  describe 'POST /emails' do
    let(:email) { "test@example.com" }
    let(:message) { "Hello from test!" }

    it 'queues an email sending job' do
      expect {
        post '/emails', params: { email: email, message: message }
      }.to have_enqueued_job(SendEmailJob).with(email, message).on_queue('default')
    end

    it 'returns 202 accepted status' do
      post '/emails', params: { email: email, message: message }
      expect(response).to have_http_status(:accepted)
    end

    context 'when params are missing' do
      it 'returns 400 bad request status' do
        post '/emails', params: { email: '' }
        expect(response).to have_http_status(:bad_request)
      end
    end
  end
end