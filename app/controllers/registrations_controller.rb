class RegistrationsController < Devise::RegistrationsController
  protected

  def update_resource(resource, params)
    if params["password"] && params["password"].length > 0
      super
    else
      params.delete(:current_password)
      resource.update_without_password(params)
    end
  end
end
