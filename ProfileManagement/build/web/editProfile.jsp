<%-- 
    Document   : editProfile
    Created on : Dec 3, 2026, 9:41:22 AM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Profiles</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <div class="nav">
            <a href="addProfile.jsp">Add Profile</a>
            <a href="index.jsp">View Profiles</a>
        </div>
        
        <div class="box">
            <h2>Edit Profile</h2>

            <form action="ProfileServlet" method="post">
                <input type="hidden" name="action" value="update">

                <label>Student ID (cannot be changed)</label>
                <input type="text" name="studentID" value="<c:out value='${profile.studentID}'/>" readonly>

                <label>Name</label>
                <input type="text" name="name" value="<c:out value='${profile.name}'/>" required>

                <label>Programme</label>
                <input type="text" name="programme" value="<c:out value='${profile.programme}'/>" required>

                <label>Email</label>
                <input type="email" name="email" value="<c:out value='${profile.email}'/>" required>

                <label>Hobbies</label>
                <input type="text" name="hobbies" value="<c:out value='${profile.hobbies}'/>">

                <label>Introduction</label>
                <textarea name="introduction" rows="3"><c:out value='${profile.introduction}'/></textarea>

                <br><br>
                <button type="submit">Update Profile</button>
                <a class="btn btn-red" href="ProfileServlet?action=list">Cancel</a>
            </form>
        </div>
    </body>
</html>
