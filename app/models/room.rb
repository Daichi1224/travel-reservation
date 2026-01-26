class Room < ApplicationRecord
  belongs_to :user
  has_one_attached :image

  has_many :reservations, dependent: :destroy

  def display_image
    image.attached? ? image : "base.png"
  end
end
