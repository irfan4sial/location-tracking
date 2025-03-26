class LocationSharesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_share_with, only: %i[ share_location stop_location ]

  def share_location
    shared = current_user.location_shares.create(shared_with: @shared_with, location_id: params[:location_id])
    if shared
      location = shared.location
      location.broadcast_locatin_update
      respond_to do |format|
        format.json { render json: {error: "Location shared successfully."}, status: 200 }
        format.html { redirect_to root_path, notice: "Location was successfully shared." }
      end
    else
      render json: {error: "Location not found."}, status: 404
    end
  end

  def stop_location
    location_shared = current_user.location_shares.find_by(shared_with: @shared_with)

    if location_shared
      location_shared.destroy
      respond_to do |format|
        format.html { redirect_to root_path, notice: "Location share stop successfully." }
        format.json { render json: {error: "Location share stop."}, status: 200 }
      end
    else
      render json: {error: "Location not found."}, status: 404
    end
  end

  private

  def set_share_with
    @shared_with = User.find_by(id: params[:shared_with_id])
  end
end
