This project is a simple e-commerce web application built with Node.js. It demonstrates CRUD operations, database integration, and basic web functionality for managing products, categories, and customers.

## Features
- Product management (add, update, delete, view)
- Category management
- Customer management
- SQL scripts for database setup and data import
- CLI tool for administrative tasks
- Modular route and helper structure
- EJS templating for views
- CSS styling for frontend

## Project Structure
```
eshop1/
├── cli.js                # Command-line interface for admin tasks
├── index.js              # Main application entry point
├── package.json          # Project dependencies and scripts
├── config/db/eshop.json  # Database configuration
├── public/style/style.css# Stylesheet
├── routes/indexRoutes.js # Express routes
├── sql/eshop/            # SQL scripts and CSV data
├── src/helpers.js        # Helper functions
├── views/pages/          # EJS page templates
├── views/partials/       # EJS partial templates
```

## Getting Started

### Prerequisites
- Node.js (v14+ recommended)
- npm
- A local or remote SQL database (configured in `config/db/eshop.json`)

### Installation
1. Clone the repository:
   ```bash
   git clone <repo-url>
   cd eshop1
   ```
2. Install dependencies:
   ```bash
   npm install
   ```
3. Set up the database:
   - Use the SQL scripts in `sql/eshop/` to create tables and import data:
     - `ddl.sql` for schema
     - `insert.sql` for initial data
     - `reset.sql` to reset
     - `setup.sql` for full setup
   - Import CSV files as needed for bulk data

### Running the Application
Start the server:
```bash
node index.js
```

Access the app at [http://localhost:3000](http://localhost:3000) (default port).

### CLI Usage
Run admin tasks via CLI:
```bash
node cli.js <command>
```

## Folder Details
- **routes/**: Express route handlers
- **views/**: EJS templates for pages and partials
- **public/**: Static assets (CSS)
- **sql/eshop/**: SQL scripts and CSV data
- **src/**: Helper functions
- **config/db/**: Database configuration

## Contributing
Pull requests are welcome. For major changes, please open an issue first to discuss what you would like to change.

## License
This project is licensed under the MIT License.

## Author
- [Your Name]

---
Feel free to customize this README for your specific needs.# online-store
# online-store
