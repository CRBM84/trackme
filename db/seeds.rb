# Clear existing data to prevent duplicates (Idempotent-ish)
Todo.destroy_all
Project.destroy_all
Group.destroy_all
User.destroy_all

puts "Creating Groups..."
# 1. Create Groups
family_group = Group.create!(name: "Family")
work_group = Group.create!(name: "Dev Team")

# 2. Create Default User (assigned to a group)
admin = User.create!(
  email_address: "admin@example.com",
  password: "password123",
  password_confirmation: "password123",
  group: family_group # Assigning to the first group
)

puts "Creating Projects..."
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

puts "Creating Todos..."
todos_data.each_with_index do |todo, index|
  # We associate each todo with a project AND the family_group
  Todo.create!(
    todo.merge(
      project: projects[index / 3], 
      group: family_group
    )
  )
end

puts "✅ Seeded:"
puts "- #{Group.count} groups"
puts "- #{User.count} users"
puts "- #{Project.count} projects"
puts "- #{Todo.count} todos"