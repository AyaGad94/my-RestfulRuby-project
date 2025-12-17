module Api
  module V1
    class TasksController < ApplicationController
      before_action :set_project, only: [:index, :create]
      before_action :set_task, only: [:show, :update, :destroy]

      # GET /api/v1/projects/:project_id/tasks
      def index
        tasks = @project.tasks
        render json: TaskSerializer.new(tasks).serializable_hash
      end

      # POST /api/v1/projects/:project_id/tasks
      def create
        task = @project.tasks.build(task_params)
        if task.save
          render json: TaskSerializer.new(task).serializable_hash, status: :created
        else
          render json: { errors: task.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def show
        render json: TaskSerializer.new(@task).serializable_hash
      end

      def update
        if @task.update(task_params)
          render json: TaskSerializer.new(@task).serializable_hash
        else
          render json: { errors: @task.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        @task.destroy
        head :no_content
      end

      private

      def set_project
        @project = Project.find(params[:project_id])
      end

      def set_task
        @task = Task.find(params[:id])
      end

      def task_params
      params.permit(:title, :description, :status, :priority, :due_date)
      end


    end
  end
end
