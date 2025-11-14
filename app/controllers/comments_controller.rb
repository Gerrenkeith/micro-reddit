class CommentsController < ApplicationController
  USERNAME = Rails.application.credentials.http_basic_authentication[:username]
  PASSWORD = Rails.application.credentials.http_basic_authentication[:password]

  http_basic_authenticate_with(
    name: USERNAME,
    password: PASSWORD
  )

  before_action :set_context, only: [:edit, :update, :destroy]
# app/controllers/comments_controller.rb

def create
    @user = User.find(params[:user_id]) # The user who is submitting the comment
  # Find the parent Post object
  @post = Post.find(params[:post_id])
  
  # 1. Build the comment through the association, which sets the post_id automatically.
  # 2. Merge the user_id of the currently logged-in user (or a placeholder).
  @comment = @post.comments.build(comment_params.merge(user_id: @user.id)) # Use current_user.id

  if @comment.save
    redirect_to @user, notice: 'Comment created successfully.'
  else
    # If it fails validation, you typically redirect back or re-render the post show page
    redirect_to @user, alert: 'Comment could not be saved.' 
  end
end

  def edit
  end

  def update
    if @comment.update(comment_params)
      redirect_to user_post_path(@user, @post)
    else
      render :edit, status: :unprocessable_entity
    end
  end

 def destroy
    # 1. @comment is already found by the before_action
    @comment.destroy
    
    # 2. Redirect back to the post's show page after deletion
    redirect_to @user, status: :see_other, notice: "Comment was successfully deleted."
  end

  private
  def set_context
    @user = User.find(params[:user_id])
    @post = @user.posts.find(params[:post_id])
    @comment = @post.comments.find(params[:id])
  end

  def comment_params
    params.require(:comment).permit(:commenter, :body, :status)
  end
end
