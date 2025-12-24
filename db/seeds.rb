# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

Todo.destroy_all
Project.destroy_all

projects = Project.create!([
  { name: "Personal", active: true },
  { name: "Work", active: true },
  { name: "Learning Rails", active: true },
  { name: "Fitness", active: true },
  { name: "Side Project", active: false }
])

todos_data = [
  # Personal
  { name: "Buy groceries", description: "Milk, eggs, bread", completed: false, priority: 2 },
  { name: "Call family", description: "Catch up with parents", completed: true, priority: 1 },
  { name: "Clean apartment", description: "Living room and kitchen", completed: false, priority: 3 },

  # Work
  { name: "Reply to emails", description: "Inbox zero goal", completed: true, priority: 1 },
  { name: "Prepare meeting notes", description: "Sprint planning", completed: false, priority: 2 },
  { name: "Fix bug #142", description: "Null reference in reports", completed: false, priority: 3 },

  # Learning Rails
  { name: "Read ActiveRecord guides", description: "Associations and validations", completed: true, priority: 1 },
  { name: "Build seed data", description: "Practice database seeding", completed: true, priority: 2 },
  { name: "Write model tests", description: "RSpec basics", completed: false, priority: 3 },

  # Fitness
  { name: "Morning run", description: "5km easy pace", completed: true, priority: 1 },
  { name: "Stretching", description: "15 minutes mobility", completed: false, priority: 1 },
  { name: "Plan workout week", description: "Strength + cardio", completed: false, priority: 2 },

  # Side Project
  { name: "Define MVP scope", description: "Core features only", completed: true, priority: 1 },
  { name: "Set up repo", description: "GitHub + README", completed: true, priority: 1 },
  { name: "Deploy first version", description: "Render or Fly.io", completed: false, priority: 3 }
]

todos_data.each_with_index do |todo, index|
  Todo.create!(
    todo.merge(project: projects[index / 3])
  )
end

puts "Seeded #{Project.count} projects and #{Todo.count} todos 🌱"
