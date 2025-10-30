class EmailsController < ApplicationController
  def create
    email = params[:email]
    message = params[:message]

    SendEmailJob.perform_later(email, message)

    render json: { status: 'queued', email: email }, status: :accepted
  end
end
