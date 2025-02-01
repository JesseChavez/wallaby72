class PublicHolidaysController < ApplicationController
  before_action :set_public_holiday, only: %i[ show edit update destroy ]

  # GET /public_holidays
  def index
    @public_holidays = PublicHoliday.all
  end

  # GET /public_holidays/1
  def show
  end

  # GET /public_holidays/new
  def new
    @public_holiday = PublicHoliday.new
  end

  # GET /public_holidays/1/edit
  def edit
  end

  # POST /public_holidays
  def create
    @public_holiday = PublicHoliday.new(public_holiday_params)

    if @public_holiday.save
      redirect_to @public_holiday, notice: "Public holiday was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /public_holidays/1
  def update
    if @public_holiday.update(public_holiday_params)
      redirect_to @public_holiday, notice: "Public holiday was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /public_holidays/1
  def destroy
    @public_holiday.destroy!
    redirect_to public_holidays_url, notice: "Public holiday was successfully destroyed.", status: :see_other
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_public_holiday
      @public_holiday = PublicHoliday.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def public_holiday_params
      params.require(:public_holiday).permit(:holiday_date, :status_code, :notes)
    end
end
