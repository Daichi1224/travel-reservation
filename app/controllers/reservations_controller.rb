class ReservationsController < ApplicationController
  before_action :authenticate_user!

  def create
    @room = Room.find(params[:room_id])
    @reservation = @room.reservations.build(reservation_params)
    @reservation.user_id = current_user.id

    stay_days = (@reservation.end_date - @reservation.start_date).to_i

    if stay_days <= 0
      redirect_to @room, alert: "チェックアウト日はチェックイン日より後の日付を選択してください"
      return
    end

    @reservation.total_price = stay_days * @room.price * @reservation.count

    if @reservation.save
      redirect_to reservation_path(@reservation), notice: "予約が完了しました"
    else
      render "rooms/show", status: :unprocessable_entity
    end
  end

  def show
    @reservation = Reservation.find(params[:id])
  end

  def index
    @reservations = current_user.reservations
  end

  private

  def reservation_params
    params.require(:reservation).permit(:start_date, :end_date, :count)
  end
end
