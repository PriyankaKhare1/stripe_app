# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require "faker"

Post.destroy_all

puts "Seeding posts..."

Post.create!(
  title: "Aaroo’s Cute Tantrums",
  video_url: "https://youtu.be/jCZsp-OVCtk?si=NbuWZYha7DQJbiex",
  created_at: Faker::Time.backward(days: 7),
  updated_at: Time.now,
  pro: true
)

Post.create!(
  title: "Getting Ready for the Shoot – “Sabki Baaratein Aayi” Song",
  video_url: "https://youtu.be/slgW2giJXW8?si=FM0-WDVMAsz3pwkn",
  created_at: Faker::Time.backward(days: 5),
  updated_at: Time.now
)

Post.create!(
  title: "Shopping Time Again!",
  video_url: "https://youtu.be/Harn82lRRYA?si=zOlHajqfas1R-0W1",
  created_at: Faker::Time.backward(days: 3),
  updated_at: Time.now,
  pro: true
)

Post.create!(
  title: "Back with Another Shoot & Aaroo’s Fun Tantrums – Hope You Enjoy",
  video_url: "https://youtu.be/ag1HLVcxy3s?si=92Gi0rsiDIF_13di",
  created_at: Faker::Time.backward(days: 2),
  updated_at: Time.now
)

puts "Email: #{Rails.application.credentials.dig(:admin, :email).inspect}"

admin_email = Rails.application.credentials.dig(:admin, :email)
admin_password = Rails.application.credentials.dig(:admin, :password)

if admin_email.present? && admin_password.present?
  unless User.exists?(email: admin_email)
    User.create!(
      email: admin_email,
      password: admin_password,
      password_confirmation: admin_password
    )

    puts "✅ Admin user created"
  else
    puts "ℹ️ Admin user already exists"
  end
else
  puts "⚠️ Admin credentials not found in credentials file"
end

puts "✅ Done seeding!"

