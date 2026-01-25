class Reservation < ApplicationRecord
  belongs_to :user
  belongs_to :room

  validates :start_date, presence: true
  validates :end_date, presence: true
  validates :count, presence: true, numericality: { greater_than: 0 }

  validate :date_cannot_be_in_the_past

  def date_cannot_be_in_the_past
    if start_date.present? && start_date < Date.today
      errors.add(:start_date, "は今日以降の日付を選択してください")
    end

    if end_date.present? && end_date <= start_date
      errors.add(:end_date, "はチェックイン日より後の日付を選択してください")
    end
  end
end
