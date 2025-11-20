class AddColumnKindToVehicle < ActiveRecord::Migration[8.0]
  def change
    add_column :vehicles, :kind, :string
  end
end
