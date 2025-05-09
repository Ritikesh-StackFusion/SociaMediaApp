class Comment < ApplicationRecord
  has_many :likes , as: :likeable, dependent: :destroy
  belongs_to :user
  belongs_to :post
  validates :comment, presence: true
  validates :user_id, presence: true
  validates :post_id, presence: true
end
