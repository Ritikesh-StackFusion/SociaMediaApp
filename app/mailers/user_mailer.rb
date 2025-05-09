class UserMailer < ApplicationMailer
  default from: 'no-reply@myapp.com'

  def welcome_email(user)
    @user = user
    @url  = 'http://localhost:3000/login'  # Update with your actual login URL
    mail(to: @user.email, subject: 'Welcome to MyApp!')
  end
end