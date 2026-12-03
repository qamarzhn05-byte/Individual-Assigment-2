<%-- 
    Document   : profile
    Created on : Dec 3, 2026, 9:40:45 AM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:useBean id="profile" class="profile.bean.ProfileBean" scope="request" />
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Profile Saved</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <div class="nav">
            <a href="addProfile.jsp">Add Profile</a>
            <a href="index.jsp">View Profiles</a>
        </div>
        
        <div class="box">
            <h2>Profile Saved Successfully</h2>
            <p><b>Student ID:</b> <jsp:getProperty name="profile" property="studentID" /></p>
            <p><b>Name:</b> <jsp:getProperty name="profile" property="name" /></p>
            <p><b>Programme:</b> <jsp:getProperty name="profile" property="programme" /></p>
            <p><b>Email:</b> <jsp:getProperty name="profile" property="email" /></p>
            <p><b>Hobbies:</b> <jsp:getProperty name="profile" property="hobbies" /></p>
            <p><b>Introduction:</b> <jsp:getProperty name="profile" property="introduction" /></p>
            
            <a class="btn" href="ProfileServlet?action=list">View All</a>
        </div>
    </body>
</html>
