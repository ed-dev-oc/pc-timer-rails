# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# User.find_or_create_by(email: "admin@admin.com") do |user|
#   user.password = "admin123"
#   user.password_confirmation = "admin123"
#   user.role = :admin
# end

Setting.ensure_defaults!

if Rails.env == "development"
  owner_user = User.find_or_create_by(email: ENV.fetch("OWNER_EMAIL")) do |u|
    return unless u.new_record?

    u.password = ENV.fetch("OWNER_PASSWORD")
    u.password_confirmation = ENV.fetch("OWNER_PASSWORD")
    u.role = :owner
  end

  owner_user.save!
end
