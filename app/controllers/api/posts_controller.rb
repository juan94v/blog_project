class Api::PostsController < ApplicationController
  def index
    post = Post.all

    render json: { post: post }, status: :ok
  end

  def create
    post = Post.new(permitted_params)

    if post.save
      PostNotificationJob.perform_later(post)
      render json: { post: post }, status: :created
    else
      render status: :unprocessable_entity
    end
  end

  private

  def permitted_params
    params
      .require(:post)
      .permit(
        :title,
        :body,
        :author_id
      )
  end
end
