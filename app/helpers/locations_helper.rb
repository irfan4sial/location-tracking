module LocationsHelper

  def get_shared_users
    User.where.not(id: current_user.id)
  end
end
