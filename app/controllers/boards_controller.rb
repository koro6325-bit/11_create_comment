class BoardsController < ApplicationController
  def index
    @boards = Board.includes(:user)
  end # indexの終わり

  def new
    @board = Board.new
  end # 
  
  newの終わり
  def create
    @board = current_user.boards.build(board_params)
    if @board.save
      redirect_to boards_path, success: t('defaults.flash_message.created', item: Board.model_name.human)
    else
      flash.now[:danger] = t('defaults.flash_message.not_created', item: Board.model_name.human)
      render :new, status: :unprocessable_entity
    end
  end

  private

  def board_params
    params.require(:board).permit(:title, :body)
  end
end クラスの終わり
