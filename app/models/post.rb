# class Post < ApplicationRecord
#   belongs_to :user
#   validates :user, presence: true
#   has_one_attached :image, presence :true
#   validates :image, content_type: ['image/png', 'image/jpg', 'image/jpeg', 'image/gif']  # Only allow images and gifs

# end


class Post < ApplicationRecord
  has_many :likes, as: :likeable, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_one_attached :image
  belongs_to :user
  validates :user, presence: true
  validates :image, presence: true
  validate :image_type  # Custom validation to check image type

  private

  def image_type
    return unless image.attached?

    # Check if the file type is one of the allowed formats
    unless image.content_type.in?(%w(image/png image/jpg image/jpeg image/gif))
      errors.add(:image, 'must be a PNG, JPG, JPEG, or GIF')
    end
  end
end
