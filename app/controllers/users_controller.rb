class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user, only: %i[ show ]

  def index
    @users = User.all
    @location = Location.new
  end

  private

  def set_user
    @user = User.find(params.expect(:id))
  end
end
