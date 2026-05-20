class Restaurant < ApplicationRecord
  CATEGORIES = ["chinese", "italian", "japanese", "french", "belgian"]
  has_many :reviews, dependent: :destroy
  validates :name, :address, :category, :phone_number,  presence: true
  validates :category, inclusion: { in: ["chinese", "italian", "japanese", "french", "belgian"],  message: "%{value} n'est pas un choix autorisé." }
end
