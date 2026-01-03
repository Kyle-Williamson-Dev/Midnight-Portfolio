class MessagesController < ApplicationController
  def new
  end

  def create
    name  = params[:name]
    email = params[:email]
    phone = params[:phone]
    body  = params[:message]

    if name.present? && email.present? && body.present?
      ContactMailer.contact_email(name, email, phone, body).deliver_now
      redirect_to contact_path, notice: "Your message has been sent! Thank you for contacting Figure+Form."
    else
      flash.now[:alert] = "Please fill out all fields"
      render :new
    end
  end
end
