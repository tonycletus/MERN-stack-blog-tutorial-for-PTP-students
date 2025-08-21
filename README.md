# MERN Blog Tutorial

A full-stack blog application built with the MERN stack (MySQL, Express.js, React.js, Node.js) featuring user authentication and blog post management.

## 🚀 Features

- **Backend API** with Express.js and MySQL
- **User Authentication** (Register/Login endpoints)
- **Blog Post Management** (CRUD operations)
- **Environment Configuration** with dotenv
- **Promise-based MySQL** connections for better async handling

## 📋 Prerequisites

Before running this application, make sure you have the following installed:

- **Node.js** (v14 or higher)
- **MySQL** (v8.0 or higher)
- **npm** or **yarn**

## 🛠️ Installation

1. **Clone the repository**
   ```bash
   git clone <your-repo-url>
   cd MERN-stack-blog-tutorial-for-PTP-students/
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Set up environment variables**
   
   Create a `.env` file in the root directory:
   ```env
   DBHOST=localhost
   DBUSER=blog_admin
   DBPASSWORD=123456
   DBNAME=blog
   PORT=3000
   ```

4. **Set up MySQL database**
   
   Create a MySQL database and user:
   ```sql
   CREATE DATABASE blog;
   CREATE USER 'blog_admin'@'localhost' IDENTIFIED BY '123456';
   GRANT ALL PRIVILEGES ON blog.* TO 'blog_admin'@'localhost';
   FLUSH PRIVILEGES;
   ```

5. **Create the posts table**
   ```sql
   USE blog;
   CREATE TABLE posts (
       id INT AUTO_INCREMENT PRIMARY KEY,
       title VARCHAR(255) NOT NULL,
       content TEXT NOT NULL,
       author VARCHAR(100) NOT NULL,
       created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
       updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
   );
   ```

## 🚀 Running the Application

1. **Start the server**
   ```bash
   npm start
   ```
   
   Or for development with nodemon:
   ```bash
   npm run dev
   ```

2. **Access the API**
   
   The server will start on `http://localhost:3000`

## 📚 API Documentation

### Base URL
```
http://localhost:3000/api
```

### Endpoints

#### Get All Posts
```http
GET /api/posts
```

**Response:**
```json
[
  {
    "id": 1,
    "title": "My First Blog Post",
    "content": "This is the content of my first blog post...",
    "author": "John Doe",
    "created_at": "2024-01-01T10:00:00.000Z",
    "updated_at": "2024-01-01T10:00:00.000Z"
  }
]
```

#### Register User (Coming Soon)
```http
POST /api/register
```

#### Login User (Coming Soon)
```http
POST /api/login
```

## 📁 Project Structure

```
MERN-stack-blog-tutorial-for-PTP-students/
├── db.js              # Database connection configuration
├── server.js          # Express server and API routes
├── package.json       # Project dependencies and scripts
├── package-lock.json  # Dependency lock file
└── README.md         # Project documentation
```

## 🔧 Configuration

### Database Configuration
The application uses MySQL with the following configuration (via environment variables):

- **Host**: `DBHOST` (default: localhost)
- **User**: `DBUSER` (default: blog_admin)
- **Password**: `DBPASSWORD` (default: 123456)
- **Database**: `DBNAME` (default: blog)

### Server Configuration
- **Port**: `PORT` (default: 3000)

## 🛠️ Development

### Available Scripts

- `npm start` - Start the production server
- `npm run dev` - Start the development server with nodemon
- `npm install` - Install dependencies

### Dependencies

#### Production Dependencies
- `express` - Web framework for Node.js
- `mysql2` - MySQL client for Node.js with promise support
- `dotenv` - Environment variable management

#### Development Dependencies
- `nodemon` - Auto-restart server during development

## 🔒 Security Considerations

- Use strong passwords for your MySQL database
- Store sensitive information in environment variables
- Consider implementing input validation and sanitization
- Add authentication middleware for protected routes

## 🐛 Troubleshooting

### Common Issues

1. **Database Connection Error**
   - Ensure MySQL is running
   - Verify database credentials in `.env` file
   - Check if the database and user exist

2. **Port Already in Use**
   - Change the PORT in your `.env` file
   - Kill processes using port 3000

3. **Module Not Found Errors**
   - Run `npm install` to install dependencies
   - Check if all dependencies are listed in `package.json`

## 📝 License

This project is open source and available under the [MIT License](LICENSE).

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## 📞 Support

If you encounter any issues or have questions, please open an issue on the GitHub repository.

---

**Happy Coding! 🚀**
