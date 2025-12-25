# Trackme

A todo and project management application built with Ruby on Rails 8 and styled with Tailwind CSS.

## Features

### Project Management
- Create, edit, and delete projects
- View all projects in a clean, organized list
- Each project contains multiple todos

### Todo Management
- Create and manage todos with detailed information
- Set priority levels for tasks
- Add descriptions to provide context
- Associate todos with specific projects
- Edit or delete todos as needed

### Authentication
- Secure user authentication with Rails 8's built-in authentication system
- User registration and login
- Password recovery
- Session management
- User-specific projects and todos

### Modern UI/UX
- Clean, responsive design with Tailwind CSS
- Smooth hover effects and transitions
- Intuitive card-based layouts
- Color-coded status badges for quick visual scanning
- Mobile-friendly interface
- Beautiful gradient backgrounds
- Professional landing page with quick access cards

## Tech Stack

- **Framework**: Ruby on Rails 8
- **Authentication**: Rails 8 built-in authentication
- **Styling**: Tailwind CSS
- **Database**: SQLite3

## Getting Started

### Prerequisites
- Ruby 3.2+ 
- Rails 8.0+

### Installation

1. Clone the repository
```bash
git clone https://github.com/yourusername/trackme.git
cd trackme
```

2. Install dependencies
```bash
bundle install
```

3. Set up the database
```bash
rails db:create
rails db:migrate
rails db:seed
```

4. Start the server
```bash
rails server
```

5. Visit `http://localhost:3000` in your browser

## Usage

### Getting Started
1. Sign up for a new account or sign in if you already have one
2. You'll be directed to the landing page with quick access to Projects and Todos


## Project Structure

```
app/
├── controllers/
│   ├── application_controller.rb
│   ├── home_controller.rb
│   ├── projects_controller.rb
│   └── todos_controller.rb
├── models/
│   ├── user.rb
│   ├── project.rb
│   └── todo.rb
└── views/
    ├── home/
    │   └── index.html.erb
    ├── projects/
    │   ├── index.html.erb
    │   ├── show.html.erb
    │   ├── new.html.erb
    │   ├── edit.html.erb
    │   └── _form.html.erb
    └── todos/
        ├── index.html.erb
        ├── show.html.erb
        ├── new.html.erb
        ├── edit.html.erb
        ├── _form.html.erb
        └── _todo.html.erb
```

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Future Enhancements

Potential features for future development:
- Due dates for todos
- Tags and categories
- Search and filtering
- Collaboration features
- Email notifications
- Dark mode toggle
- Drag-and-drop todo ordering
- Progress analytics and charts