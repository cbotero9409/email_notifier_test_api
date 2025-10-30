class SendEmailJob < ApplicationJob
  queue_as :default

  def perform(email, message)
    NotificationMailer.notify(email, message).deliver_now
  end
end
