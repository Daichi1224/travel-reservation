class User < ApplicationRecord
  has_one_attached :avatar
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :rooms, dependent: :destroy

  has_many :reservations, dependent: :destroy

  attr_accessor :remove_avatar

  before_save :purge_avatar, if: -> { remove_avatar == '1' }

  private

  def purge_avatar
    avatar.purge_later
  end
end
