class ApplicationMailer < ActionMailer::Base
  default from: -> { Rails.application.credentials.dig(:smtp, :user_name) || "no-reply@example.com" }
  layout "mailer"
end
