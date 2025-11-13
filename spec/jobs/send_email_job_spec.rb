require 'rails_helper'

RSpec.describe SendEmailJob, type: :job do
  let(:email) { 'test@example.com' }
  let(:message) { 'Hello from sidekiq' }

  before do
    ActionMailer::Base.deliveries.clear
  end

  it 'enqueues the job' do
    expect {
      SendEmailJob.perform_later(email, message)
    }.to have_enqueued_job(SendEmailJob).on_queue('default').with(email, message)
  end

  it 'executes the job correctly' do
    Sidekiq::Testing.inline! do
        expect {
          SendEmailJob.perform_now(email, message)
      }.to change { ActionMailer::Base.deliveries.count }.by(1)
    end    
  end

  context 'when email sending fails' do
    let(:email) { 'invalid_email' }

    it "raises an error" do
      expect {
        perform_enqueued_jobs do
          SendEmailJob.perform_later(email, message)
        end
      }.to raise_error(StandardError)

    end
  end
end