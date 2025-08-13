class Admin::DashboardController < ApplicationController
  before_action :authenticate_admin!

  def index
    render json: { message: 'Área protegida para admins' }
  end
end
