class VehiclesController < ApplicationController
    def index
        @vehicles=Vehicle.all
    end

    def new
        @vehicle=Vehicle.new
    end

    def create
        @vehicle=Vehicle.new(vehicle_params)

        if @vehicle.save
      redirect_to vehicles_path, notice: "Veículo cadastrado com sucesso!"

        else
      render :new, status: :unprocessable_entity
    end

    private


def vehicle_params
    params.require(:vehicle).permit(:brand, :model, :year, :kind)
  end

 end

end