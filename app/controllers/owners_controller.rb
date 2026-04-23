class OwnersController < ApplicationController
	def index
		@owners = Owner.includes(:pets).all 
	end
	def show
		@owner = Owner.find(params[:id])
		@pets = @owner.pets
	end
end