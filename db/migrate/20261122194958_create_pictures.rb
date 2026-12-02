class CreatePictures < ActiveRecord::Migration[8.1]
  def change
    create_table :pictures do |t|
      t.string :title
      t.text :picture_url

      t.timestamps
    end
  end
end
