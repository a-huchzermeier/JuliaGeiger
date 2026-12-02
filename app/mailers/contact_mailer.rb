class ContactMailer < ApplicationMailer
  RECIPIENT = Rails.application.credentials.contact_recipient

  def new_request(contact_request)
    @contact_request = contact_request

    mail(
      to: RECIPIENT,
      reply_to: contact_request.email,
      subject: "Neue Kontaktanfrage: #{contact_request.category} – #{contact_request.full_name}"
    )
  end
end
