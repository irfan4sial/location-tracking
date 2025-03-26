class CreateLocationShares < ActiveRecord::Migration[8.0]
  def change
    create_table :location_shares do |t|
      t.references :user, null: false, foreign_key: true
      t.references :shared_with, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
  end
end
