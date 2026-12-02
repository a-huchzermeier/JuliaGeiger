class ContactRequest < ApplicationRecord
  CATEGORIES = [
    "Hochzeitsreportagen",
    "Standesamtliche Trauungen",
    "Paarfotografie",
    "Porträts",
    "Familienfotografie",
    "Eventfotografie",
    "People- und Lifestylefotografie",
    "Business- und Personal-Branding-Fotografie"
  ].freeze

  normalizes :email, with: ->(email) { email.strip.downcase }
  normalizes :first_name, :last_name, :location, with: ->(name) { name.strip }

  validates :first_name, :last_name, presence: true, length: { maximum: 100 }
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }, confirmation: { case_sensitive: false }
  validates :email_confirmation, presence: true
  validates :category, inclusion: { in: CATEGORIES }
  validates :message, presence: true, length: { maximum: 5000 }
  validates :location, length: { maximum: 200 }

  def full_name
    "#{first_name} #{last_name}"
  end
end
