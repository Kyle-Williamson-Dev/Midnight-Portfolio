class ContactMailer < ApplicationMailer
  def contact_email(name, email, phone, message)
    @name     = name
    @email    = email
    @phone    = phone
    @message  = message

    mail(
      to: "figureplusform@gmail.com",
      subject: "New Inquiry from #{@name}"
    )
  end
end
