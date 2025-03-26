class LocationShare < ApplicationRecord
  belongs_to :user
  belongs_to :shared_with, class_name: 'User'
  belongs_to :location

  def self.get_shared_with_me(current_user)
    where(shared_with_id: current_user.id)&.first
  end
end
