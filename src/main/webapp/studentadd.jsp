<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

<div class="card shadow p-4">

<h2>Add Student</h2>

<form action="addStudent" method="post">

<input type="number" name="studentId"
class="form-control mb-3"
placeholder="Student ID" required>

<input type="text" name="studentName"
class="form-control mb-3"
placeholder="Student Name" required>

<input type="text" name="roomNumber"
class="form-control mb-3"
placeholder="Room Number" required>

<input type="date" name="admissionDate"
class="form-control mb-3" required>

<input type="number" name="feesPaid"
class="form-control mb-3"
placeholder="Fees Paid" required>

<input type="number" name="pendingFees"
class="form-control mb-3"
placeholder="Pending Fees" required>

<button class="btn btn-primary">
Add Student
</button>

</form>

</div>
</div>

</body>
</html>