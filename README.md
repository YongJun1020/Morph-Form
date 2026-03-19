# Morph Form

Transaction management application with currency support.

## Features

- Add transactions with amount, currency, date, and description
- View transaction history in a table
- Currency formatting (e.g., MYR displays as RM)
- Input validation (max 2 decimal places)

## Tech Stack

- Vue 3 + TypeScript
- Vite
- Tailwind CSS
- PHP (backend)
- MySQL (database)

## Setup

### 1. Clone the repository

```sh
git clone "https://github.com/YongJun1020/Morph-Form"
cd morph-digital
```

### 2. Setup Database

#### Option A: Command Line
1. Open MySQL (via terminal or tools like MySQL Workbench)
2. Import the database:

   ```sh
   mysql -u root -p < backend/database.sql
   ```

#### Option B: WAMP (phpMyAdmin)
1. Start WAMP and ensure MySQL is running
2. Click the WAMP icon in system tray → phpMyAdmin
3. Login (default: username `root`, no password)
4. Click "Import" at the top
5. Choose `backend/database.sql` and click "Go"
6. Database `morph_digital` and table `transactions` will be created

### 3. Install dependencies

```sh
npm install
```

### 4. Start development server

```sh
npm run dev
```

This runs:
- Vite dev server on `http://localhost:5173`
- PHP backend on `http://localhost:8000`

### 5. Open in browser

Visit `http://localhost:8000`