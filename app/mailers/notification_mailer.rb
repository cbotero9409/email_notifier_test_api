class NotificationMailer < ApplicationMailer
  default from: "no-reply@example.com"

  def notify(email, message)
    @message = message
    mail(to: email, subject: "Notification from API")
  end
end
