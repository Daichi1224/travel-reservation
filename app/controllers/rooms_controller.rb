class RoomsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]

  def new
    @room = Room.new
  end

  def create
    @room = current_user.rooms.build(room_params)
    if @room.save
      redirect_to @room, notice: "施設を登録しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @room = Room.find(params[:id])
  end

  def index
    @rooms = Room.all

    if params[:area].present?
      @rooms = @rooms.where("address LIKE ?", "%#{params[:area]}%")
    end

    if params[:keyword].present?
      @rooms = @rooms.where("name LIKE ? OR introduction LIKE ?", "%#{params[:keyword]}%", "%#{params[:keyword]}%")
    end

    @count = @rooms.count
  end

  def own_rooms
    @rooms = current_user.rooms
  end

  def edit
    @room = Room.find(params[:id])
    redirect_to rooms_path, alert: "権限がありません" unless @room.user == current_user
  end

  def update
    @room = Room.find(params[:id])
    if @room.update(room_params)
      redirect_to @room, notice: "施設情報を更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def room_params
    params.require(:room).permit(:name, :introduction, :price, :address, :image)
  end
end
