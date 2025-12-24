class ProjectsController < ApplicationController
  def index
    @projects = Project.all
  end

  def show
    @project = Project.find(params[:id])
  end

  def new
    @project = Project.new
  end

  def create
    @project = Project.new(project_params)

    if @project.save
      redirect_to project_path(@project)
      flash[:notice] = "Project created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @project = Project.find(params[:id])
  end

  def project_params
    params.require(:project).permit(:name) # there is a newer convention, params.expect that is more explicit. This one is used automatically by scaffold generator
  end


  def update
    @project = Project.find(params[:id])

    if @project.update(project_params)
      flash[:notice] = "Project updated successfully."
      redirect_to project_path(@project)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @project = Project.find(params[:id])
    @project.destroy
    flash[:notice] = "Project deleted."
    redirect_to projects_path(@project)
  end
end
