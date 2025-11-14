class PostsController < ApplicationController
    USERNAME = Rails.application.credentials.http_basic_authentication[:username]
    PASSWORD = Rails.application.credentials.http_basic_authentication[:password]
    
    http_basic_authenticate_with(
        name: USERNAME,
        password: PASSWORD,
        except: [:index] # This exempts the index action
    )
    
        def index
            @user = User.find(params[:user_id])
            @posts = @user.posts
        end

        def show
            @user = User.find(params[:user_id])
            @post = @user.posts.find(params[:id])
        end

         def edit
            @user = User.find(params[:user_id])
            @post = @user.posts.find(params[:id])
        end

        def update 
            @user = User.find(params[:user_id])
            @post = @user.posts.find(params[:id])
            if @post.update(post_params)
                redirect_to @user
            else 
                render :edit, status: :unprocessable_entity
            end
        end

  

        def create
            @user = User.find(params[:user_id])
            @post = @user.posts.create(post_params)     
            redirect_to user_path(@user)
        end

        def destroy
             @user = User.find(params[:user_id])
             @post = @user.posts.find(params[:id])
             @post.destroy
             redirect_to user_path(@user), status: :see_other
        end

    private

    def post_params
        params.require(:post).permit(:title, :body, :status)
    end
end
