class LocationsController < ApplicationController
  before_action :authenticate_user!
  before_action :find_user, only: %i[live_location history_location]
  before_action :set_location, only: %i[ show edit update destroy ]
  before_action :check_location_shared, only: %i[history_location]

  def index
    @locations = current_user.locations.all
    @shared_location = LocationShare.get_shared_with_me(current_user)
  end

  def show
  end

  def live_location
    @shared_me = LocationShare.get_shared_with_me(@user)
    @location = @shared_me&.location
    if !@location
      return redirect_to root_path, notice: "Location was not found."
    end
    # render json: { location: @location}
  end

  def history_location
    locations = @user.locations.get_history_locations

    render json: locations, status: :ok
  end

  def new
    @location = Location.new
  end

  def edit
  end

  def create
    @location = current_user.locations.new(location_params)

    respond_to do |format|
      if @location.save
        format.html { redirect_to location_path(id: @location.id, user_id: current_user), notice: "Location was successfully created." }
        format.json { render :show, status: :created, location: @location }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @location.errors, status: :unprocessable_entity }
      end
    end
  end

  def update
    respond_to do |format|
      if @location.update(location_params)
        format.html { redirect_to @location, notice: "Location was successfully updated." }
        format.json { render :show, status: :ok, location: @location }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @location.errors, status: :unprocessable_entity }
      end
    end
  end

  def destroy
    respond_to do |format|
      if @location.destroy
        format.html { redirect_to root_path, notice: "Location was successfully deleted." }
        format.json { render :show, status: :ok, location: @location }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @location.errors, status: :unprocessable_entity }
      end
    end
  end


  private

  def find_user
    @user = User.find_by(id: params[:user_id])
    return render json: { error: "User not found" }, status: :not_found unless @user
  end

  def check_location_shared
    unless LocationShare.exists?(user: @user, shared_with: current_user)
      render json: {error: "Not found"}, status: :not_found
    end
  end

  def set_location
    @location = current_user.locations.find(params.expect(:id))
  end

  def location_params
    params.expect(location: [ :latitude, :longitude ])
  end
end
