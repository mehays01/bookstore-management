<?php include 'db.php'; ?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bookstore Management System</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <h1>Bookstore Management System</h1>
        <nav>
            <a href="index.php">Home</a>
            <a href="books.php">Books</a>
            <a href="customers.php">Customers</a>
            <a href="orders.php">Orders</a>
            <a href="reports.php">Reports</a>
        </nav>
    </header>

    <main class="container">
        <section class="card">
            <h2>Welcome</h2>
            <p>This frontend connects to the BMS MySQL database and allows users to view and manage bookstore data.</p>
        </section>

        <section class="grid">
            <div class="card">
                <h3>Books</h3>
                <p>View inventory, add books, and delete books.</p>
                <a class="button" href="books.php">Go to Books</a>
            </div>

            <div class="card">
                <h3>Customers</h3>
                <p>View customer records stored in the database.</p>
                <a class="button" href="customers.php">Go to Customers</a>
            </div>

            <div class="card">
                <h3>Orders</h3>
                <p>View customer orders and update order status.</p>
                <a class="button" href="orders.php">Go to Orders</a>
            </div>

            <div class="card">
                <h3>Reports</h3>
                <p>Display SQL views and report data.</p>
                <a class="button" href="reports.php">Go to Reports</a>
            </div>
        </section>
    </main>
</body>
</html>
