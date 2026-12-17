<?php
include 'db.php';

$catalog = $conn->query("SELECT * FROM Catalog");
$lowStock = $conn->query("SELECT * FROM LowStockAlert");
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reports</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <h1>Reports</h1>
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
            <h2>Catalog View</h2>
            <table>
                <tr>
                    <th>Book ID</th>
                    <th>Title</th>
                    <th>Author</th>
                    <th>Publisher</th>
                    <th>Genre</th>
                    <th>Year</th>
                    <th>Price</th>
                    <th>Quantity</th>
                </tr>
                <?php while ($row = $catalog->fetch_assoc()) { ?>
                    <tr>
                        <td><?php echo $row['bookid']; ?></td>
                        <td><?php echo $row['title']; ?></td>
                        <td><?php echo $row['author']; ?></td>
                        <td><?php echo $row['publisher']; ?></td>
                        <td><?php echo $row['genre']; ?></td>
                        <td><?php echo $row['year']; ?></td>
                        <td>$<?php echo $row['price']; ?></td>
                        <td><?php echo $row['quantity']; ?></td>
                    </tr>
                <?php } ?>
            </table>
        </section>

        <section class="card">
            <h2>Low Stock Alert View</h2>
            <table>
                <tr>
                    <th>Title</th>
                    <th>Genre</th>
                    <th>Quantity</th>
                    <th>Author</th>
                    <th>Publisher</th>
                </tr>
                <?php while ($row = $lowStock->fetch_assoc()) { ?>
                    <tr>
                        <td><?php echo $row['title']; ?></td>
                        <td><?php echo $row['genre']; ?></td>
                        <td><?php echo $row['quantity']; ?></td>
                        <td><?php echo $row['author']; ?></td>
                        <td><?php echo $row['publisher']; ?></td>
                    </tr>
                <?php } ?>
            </table>
        </section>
    </main>
</body>
</html>
