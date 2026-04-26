<html>
<head>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">
<div class="card shadow p-4">

<h2>Generate Reports</h2>

<form action="reportCriteria" method="post">

<select name="reportType" class="form-control mb-3">
    <option value="pending">Pending Fees</option>
    <option value="room">Students by Room</option>
    <option value="date">Students by Date Range</option>
</select>

<input type="text"
name="roomNumber"
class="form-control mb-3"
placeholder="Room Number">

<input type="date"
name="startDate"
class="form-control mb-3">

<input type="date"
name="endDate"
class="form-control mb-3">

<button class="btn btn-info">
Generate Report
</button>

</form>

</div>
</div>

</body>
</html>