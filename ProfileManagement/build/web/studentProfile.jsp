<%-- 
    Document   : studentprofile
    Created on : Dec 3, 2026, 11:51:19 AM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Student Profile</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <div class="nav">
            <a href="index.jsp">Add Profile</a>
            <a href="ProfileServlet?action=list">View Profiles</a>
        </div>

        <div class="box profile-card">

            <!-- User icon -->
            <div class="avatar">
                <svg viewBox="0 0 24 24" width="64" height="64" fill="white">
                    <circle cx="12" cy="8" r="4.5"/>
                    <path d="M3.5 21c0-4.7 3.8-8 8.5-8s8.5 3.3 8.5 8z"/>
                </svg>
            </div>

            <h2><c:out value="${profile.name}"/></h2>
            <span class="badge"><c:out value="${profile.programme}"/></span>

            <div class="info">
                <div class="info-row">
                    <div class="info-label">Student ID</div>
                    <div class="info-value"><c:out value="${profile.studentID}"/></div>
                </div>
                <div class="info-row">
                    <div class="info-label">Email</div>
                    <div class="info-value"><c:out value="${profile.email}"/></div>
                </div>
                <div class="info-row">
                    <div class="info-label">Hobbies</div>
                    <div class="info-value"><c:out value="${profile.hobbies}"/></div>
                </div>
                <div class="info-row">
                    <div class="info-label">Introduction</div>
                    <div class="info-value"><c:out value="${profile.introduction}"/></div>
                </div>
            </div>

            <div class="actions">
                <a class="btn" href="ProfileServlet?action=list">Back to List</a>
                <a class="btn" href="ProfileServlet?action=edit&id=${profile.studentID}">Edit</a>
            </div>
        </div>
    </body>
</html>
