class EmailsController < ApplicationController
  def create
    email = params[:email]
    message = params[:message]

    if email.blank? || message.blank?
      render json: { error: "Email and message are required" }, status: :bad_request
      return
    end

    SendEmailJob.perform_later(email, message)

    render json: { status: 'queued', email: email }, status: :accepted
  end
end
