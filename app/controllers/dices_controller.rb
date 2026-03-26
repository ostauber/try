class DicesController < ApplicationController
  before_action :set_dice, only: [:show, :edit, :update, :destroy]

  def index
    @dices = Dice.all
  end

  def show
  end

  def new
    @dice = Dice.new
  end

  def edit
  end

  def create
    @dice = Dice.new(dice_params)
    if @dice.save
      redirect_to @dice, notice: 'Dice was successfully created.'
    else
      render :new
    end
  end

  def update
    if @dice.update(dice_params)
      redirect_to @dice, notice: 'Dice was successfully updated.'
    else
      render :edit
    end
  end

  def destroy
    @dice.destroy
    redirect_to dices_url, notice: 'Dice was successfully destroyed.'
  end

  private

  def set_dice
    @dice = Dice.find(params[:id])
  end

  def dice_params
    params.require(:dice).permit(:result)
  end
end
