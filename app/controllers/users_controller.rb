class UsersController < ApplicationController
  USERNAME = Rails.application.credentials.http_basic_authentication[:username]
  PASSWORD = Rails.application.credentials.http_basic_authentication[:password]

  http_basic_authenticate_with(
    name: USERNAME,
    password: PASSWORD,
    except: [:index, :show] # This exempts the index and show actions
  )

  def index
    @users = User.all
  end

  def show
    @user = User.find(params[:id])
  end

  def new 
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to @user
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @user = User.find(params[:id])
  end

  def update
    @user = User.find(params[:id])
    if @user.update(user_params)
      redirect_to @user
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
     @user = User.find(params[:id])
     @user.destroy

     redirect_to users_path, status: :see_other
  end
end

private 

def user_params
  params.require(:user).permit(:name, :username, :status)
end
