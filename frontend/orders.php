<?php
include 'db.php';

//update order status
if ($_SERVER["REQUEST_METHOD"] == "POST" && isset($_POST['update_status'])) {
    $orderid = $_POST['orderid'];
    $status = $_POST['status'];

    $sql = "UPDATE Orders SET status = '$status' WHERE orderid = $orderid";
    $conn->query($sql);
}

$orders = $conn->query("
    SELECT o.orderid, o.date, o.price, o.status, o.shippingaddress, o.username
    FROM Orders o
    ORDER BY o.orderid
");
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Orders</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <h1>Orders</h1>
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
            <h2>Order Records</h2>
            <table>
                <tr>
                    <th>Order ID</th>
                    <th>Date</th>
                    <th>Price</th>
                    <th>Status</th>
                    <th>Shipping Address</th>
                    <th>Customer</th>
                    <th>Update Status</th>
                </tr>
                <?php while ($row = $orders->fetch_assoc()) { ?>
                    <tr>
                        <td><?php echo $row['orderid']; ?></td>
                        <td><?php echo $row['date']; ?></td>
                        <td>$<?php echo $row['price']; ?></td>
                        <td><?php echo $row['status']; ?></td>
                        <td><?php echo $row['shippingaddress']; ?></td>
                        <td><?php echo $row['username']; ?></td>
                        <td>
                            <form method="POST">
                                <input type="hidden" name="orderid" value="<?php echo $row['orderid']; ?>">
                                <select name="status">
                                    <option value="Pending">Pending</option>
                                    <option value="Shipped">Shipped</option>
                                    <option value="Delivered">Delivered</option>
                                    <option value="Cancelled">Cancelled</option>
                                </select>
                                <button type="submit" name="update_status">Update</button>
                            </form>
                        </td>
                    </tr>
                <?php } ?>
            </table>
        </section>
    </main>
</body>
</html>
