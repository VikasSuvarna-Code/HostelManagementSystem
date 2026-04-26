<html>
<head>
<title>Hostel Management System</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    background: linear-gradient(to right,#1e3c72,#2a5298);
}

.card{
    border-radius:20px;
}

h1{
    font-weight:bold;
}
</style>

</head>

<body>

<div class="container mt-5">

    <div class="card p-5 shadow text-center">

        <h1>Hostel Management System</h1>
        <p>Manage student admissions, fees and reports</p>

        <a href="studentadd.jsp" class="btn btn-primary m-2">Add Student</a>

        <a href="studentupdate.jsp" class="btn btn-warning m-2">Update Student</a>

        <a href="studentdelete.jsp" class="btn btn-danger m-2">Delete Student</a>

        <a href="studentdisplay.jsp" class="btn btn-success m-2">Display Students</a>

        <a href="report_form.jsp" class="btn btn-info m-2">Reports</a>

    </div>

</div>

</body>
</html>