class Review < ApplicationRecord
  RATE = [0,1,2,3,4,5]
  belongs_to :restaurant
  validates :content, :rating,  presence: true
  validates :rating, presence: true, numericality: { only_integer: true }, inclusion: { in:[0,1,2,3,4,5] }
end
