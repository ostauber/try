class Dice < ActiveRecord::Base
  validates :result, presence: true,
                     inclusion: { in: 1..6, message: "must be between 1 and 6" }
end
