class ProjectsController < ApplicationController
  before_action :authenticate_user!

  def index
    @projects = current_user.companies.first.projects
    render json: @projects
  end

  def create
    project = current_user.companies.first.projects.create(project_params)
    render json: project
  end

  private

  def project_params
    params.require(:project).permit(:name)
  end
end
