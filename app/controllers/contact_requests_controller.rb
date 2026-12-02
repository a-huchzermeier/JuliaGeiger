class ContactRequestsController < ApplicationController
  def new
    @contact_request = ContactRequest.new
  end

  def create
    # Honeypot: Bots füllen das versteckte Feld aus, echte Besucher nicht.
    return redirect_to(contact_path, notice: "Vielen Dank für deine Nachricht!") if params[:website].present?

    @contact_request = ContactRequest.new(contact_request_params)

    if @contact_request.save
      ContactMailer.new_request(@contact_request).deliver_later
      redirect_to contact_path, notice: "Vielen Dank für deine Nachricht! Ich melde mich innerhalb von zwei Tagen bei dir."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def contact_request_params
    params.expect(contact_request: [ :first_name, :last_name, :email, :email_confirmation, :category, :event_date, :location, :message ])
  end
end
