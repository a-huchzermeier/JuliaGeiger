class AddEventDateAndLocationToContactRequests < ActiveRecord::Migration[8.1]
  def change
    add_column :contact_requests, :event_date, :date
    add_column :contact_requests, :location, :string
  end
end
