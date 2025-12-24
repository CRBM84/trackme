class Project < ApplicationRecord
  has_many :todos, dependent: :destroy
  validates :name, presence: true # presence can also pass an object with a custom message, ie presence: { message: "Please include a project name" }
end
