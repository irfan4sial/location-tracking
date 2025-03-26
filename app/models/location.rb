class Location < ApplicationRecord
  belongs_to :user
  has_many :location_shares, dependent: :destroy

  def self.get_history_locations
    where("created_at >= ?", 10.minutes.ago)
    .order(created_at: :desc)
       .group_by { |loc| loc.created_at.to_i / 20 }
       .map { |_k, v| v.first }
  end

  def broadcast_locatin_update
    ActionCable.server.broadcast("location_updates", {
      user_id: user_id,
      latitude: latitude,
      longitude: longitude,
      update_at: updated_at
    })
  end
end
