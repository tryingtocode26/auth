class TasksController < ApplicationController
  def index
    if @current_user
      @tasks = Task.where({ "user_id" => @current_user["id"] })
    else
      redirect_to "/login"
    end
  end

  def create
    if @current_user
      @task = Task.new
      @task["description"] = params["description"]
      @task["user_id"] = @current_user["id"]
      @task.save
      redirect_to "/tasks"
    else
      redirect_to "/login"
    end
  end

  def destroy
    @task = Task.find_by({ "id" => params["id"] })
    if @task && @current_user && @task["user_id"] == @current_user["id"]
      @task.destroy
    end
    redirect_to "/tasks"
  end
end
