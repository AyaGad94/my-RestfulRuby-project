module Api
  module V1
    class ProjectsController < ApplicationController
      before_action :set_user, only: [:index, :create]
      before_action :set_project, only: [:show, :update, :destroy]

      # GET /api/v1/users/:user_id/projects
      def index
        projects = @user.projects.includes(:tasks)
        render json: ProjectSerializer.new(projects, include: [:tasks]).serializable_hash
      end

      # POST /api/v1/users/:user_id/projects
      def create
        project = @user.projects.build(project_params)
        if project.save
          render json: ProjectSerializer.new(project).serializable_hash, status: :created
        else
          render json: { errors: project.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # GET /api/v1/projects/:id
      def show
        render json: ProjectSerializer.new(@project, include: [:user, :tasks]).serializable_hash
      end

      # PATCH /api/v1/projects/:id
      def update
        if @project.update(project_params)
          render json: ProjectSerializer.new(@project).serializable_hash
        else
          render json: { errors: @project.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/projects/:id
      def destroy
        @project.destroy
        head :no_content
      end

      private

      def set_user
        @user = User.find(params[:user_id])
      end

      def set_project
        @project = Project.includes(:tasks, :user).find(params[:id])
      end

      def project_params
        params.require(:project).permit(:title, :description)
      end
    end
  end
end
