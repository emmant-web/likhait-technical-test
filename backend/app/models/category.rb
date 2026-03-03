class Category < ApplicationRecord
  has_many :expenses, dependent: :destroy
  
  validates :name, presence: true, uniqueness: true, length: { minimum: 1, maximum: 50 }
end