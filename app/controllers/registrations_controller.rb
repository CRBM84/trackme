class RegistrationsController < ApplicationController
  allow_unauthenticated_access only: %i[ new create ]

  def new
    @user = User.new
  end

  def create
    ActiveRecord::Base.transaction do
      @group = Group.create!(name: params[:group_name])

      @user = @group.users.new(user_params)

      if @user.save
        start_new_session_for(@user)
        return redirect_to root_path, notice: "Welcome to TrackMe! Your account and group '#{@group.name}' have been created."
      else
        raise ActiveRecord::Rollback
      end
    end

    flash.now[:alert] = "Could not create account. Please check the errors."
    render :new, status: :unprocessable_entity
  end

  private

  def user_params
    params.require(:user).permit(:email_address, :password, :password_confirmation)
  end
end
