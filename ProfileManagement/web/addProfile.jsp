<%-- 
    Document   : addprofile
    Created on : Dec 3, 2026, 12:00:35 PM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Profile</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="nav">
        <a href="addProfile.jsp">Add Profile</a>
        <a href="index.jsp">View Profiles</a>
    </div>

    <div class="box">
        <h2>Student Profile Form</h2>

        <% if (request.getAttribute("error") != null) { %>
            <div class="error"><%= request.getAttribute("error") %></div>
        <% } %>

        <form action="ProfileServlet" method="post">
            <input type="hidden" name="action" value="save">

            <label>Student ID</label>
            <input type="text" name="studentID" maxlength="20" required>

            <label>Name</label>
            <input type="text" name="name" maxlength="100" required>

            <label>Programme</label>
            <input type="text" name="programme" maxlength="100" required>

            <label>Email</label>
            <input type="email" name="email" maxlength="100" required>

            <label>Hobbies</label>
            <input type="text" name="hobbies" maxlength="255">

            <label>Introduction</label>
            <textarea name="introduction" rows="3" maxlength="500"></textarea>

            <br><br>
            <button type="submit">Save Profile</button>
            <a class="btn btn-red" href="index.jsp">Cancel</a>
        </form>
    </div>
</body>
</html>