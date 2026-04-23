class Appointment < ApplicationRecord
    belongs_to :pet
    belongs_to :vet
    has_many :treatments
    enum :status, {scheduled: 0, in_progress: 1, completed: 2, cancelled: 3}
    validates :date, presence: true
    validates :reason, presence: true
    validates :pet_id, presence: true 
    validates :vet_id, presence: true
    validates :status, presence: true
end 