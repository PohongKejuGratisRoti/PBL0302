class TbcarsController < ApplicationController
  before_action :set_tbcar, only: %i[ show edit update destroy ]

  # GET /tbcars or /tbcars.json
  def index
    @tbcars = Tbcar.all
  end

  # GET /tbcars/1 or /tbcars/1.json
  def show
  end

  # GET /tbcars/new
  def new
    @tbcar = Tbcar.new
  end

  # GET /tbcars/1/edit
  def edit
  end

  # POST /tbcars or /tbcars.json
  def create
    @tbcar = Tbcar.new(tbcar_params)

    respond_to do |format|
      if @tbcar.save
        format.html { redirect_to @tbcar, notice: "Tbcar was successfully created." }
        format.json { render :show, status: :created, location: @tbcar }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @tbcar.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /tbcars/1 or /tbcars/1.json
  def update
    respond_to do |format|
      if @tbcar.update(tbcar_params)
        format.html { redirect_to @tbcar, notice: "Tbcar was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @tbcar }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @tbcar.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /tbcars/1 or /tbcars/1.json
  def destroy
    @tbcar.destroy!

    respond_to do |format|
      format.html { redirect_to tbcars_path, notice: "Tbcar was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_tbcar
      @tbcar = Tbcar.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def tbcar_params
      params.expect(tbcar: [ :brand, :model, :price, :year ])
    end
end
