<?php
include 'db.php';

//add book
if ($_SERVER["REQUEST_METHOD"] == "POST" && isset($_POST['add_book'])) {
    $title = $_POST['title'];
    $genre = $_POST['genre'];
    $year = $_POST['year'];
    $price = $_POST['price'];
    $quantity = $_POST['quantity'];
    $publisherid = $_POST['publisherid'];
    $authorid = $_POST['authorid'];

    $sql = "INSERT INTO Books (title, genre, year, price, quantity, publisherid, authorid)
            VALUES ('$title', '$genre', '$year', '$price', '$quantity', '$publisherid', '$authorid')";
    $conn->query($sql);
}

//delete book
if (isset($_GET['delete'])) {
    $bookid = $_GET['delete'];
    $sql = "DELETE FROM Books WHERE bookid = $bookid";
    $conn->query($sql);
}

//get books
$books = $conn->query("
    SELECT b.bookid, b.title, b.genre, b.year, b.price, b.quantity,
           a.name AS author, p.name AS publisher
    FROM Books b
    JOIN Authors a ON b.authorid = a.aid
    JOIN Publishers p ON b.publisherid = p.pid
    ORDER BY b.bookid
");

//get authors for dropdown
$authors = $conn->query("SELECT aid, name FROM Authors ORDER BY name");

//get publishers for dropdown
$publishers = $conn->query("SELECT pid, name FROM Publishers ORDER BY name");
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Books</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <header>
        <h1>Books</h1>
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
            <h2>Add a Book</h2>
            <form method="POST" class="form-grid">
                <input type="text" name="title" placeholder="Title" required>
                <input type="text" name="genre" placeholder="Genre" required>
                <input type="number" name="year" placeholder="Year" required>
                <input type="number" step="0.01" name="price" placeholder="Price" required>
                <input type="number" name="quantity" placeholder="Quantity" required>

                <select name="authorid" required>
                    <option value="">Select Author</option>
                    <?php
                    $authors->data_seek(0);
                    while ($author = $authors->fetch_assoc()) {
                        echo "<option value='{$author['aid']}'>{$author['name']}</option>";
                    }
                    ?>
                </select>

                <select name="publisherid" required>
                    <option value="">Select Publisher</option>
                    <?php
                    $publishers->data_seek(0);
                    while ($publisher = $publishers->fetch_assoc()) {
                        echo "<option value='{$publisher['pid']}'>{$publisher['name']}</option>";
                    }
                    ?>
                </select>

                <button type="submit" name="add_book">Add Book</button>
            </form>
        </section>

        <section class="card">
            <h2>Book Inventory</h2>
            <table>
                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>Genre</th>
                    <th>Year</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Author</th>
                    <th>Publisher</th>
                    <th>Action</th>
                </tr>
                <?php while ($row = $books->fetch_assoc()) { ?>
                    <tr>
                        <td><?php echo $row['bookid']; ?></td>
                        <td><?php echo $row['title']; ?></td>
                        <td><?php echo $row['genre']; ?></td>
                        <td><?php echo $row['year']; ?></td>
                        <td>$<?php echo $row['price']; ?></td>
                        <td><?php echo $row['quantity']; ?></td>
                        <td><?php echo $row['author']; ?></td>
                        <td><?php echo $row['publisher']; ?></td>
                        <td><a class="delete-link" href="books.php?delete=<?php echo $row['bookid']; ?>" onclick="return confirm('Delete this book?');">Delete</a></td>
                    </tr>
                <?php } ?>
            </table>
        </section>
    </main>
</body>
</html>
