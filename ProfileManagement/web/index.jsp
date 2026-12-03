<%-- 
    Document   : index
    Created on : Dec 3, 2026, 8:36:09 AM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
    // If opened directly, load the data through the servlet first
    if (request.getAttribute("profiles") == null) {
        response.sendRedirect("ProfileServlet?action=list");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>All Profiles</title>
        <link rel="stylesheet" href="css/style.css">
    </head>
    <body>
        <div class="nav">
            <a href="addProfile.jsp">Add Profile</a>
            <a href="index.jsp">View Profiles</a>
        </div>

        <div class="box wide">
            <h2>All Student Profiles</h2>

            <c:if test="${not empty error}">
                <div class="error"><c:out value="${error}"/></div>
            </c:if>

            <!-- Search and Filter -->
            <form action="ProfileServlet" method="get">
                <input type="hidden" name="action" value="search">

                <input type="text" name="keyword" placeholder="Search Student ID or Name"
                       value="<c:out value='${param.keyword}'/>" style="width:260px">

                <input type="text" name="programme" placeholder="Filter by Programme"
                       value="<c:out value='${param.programme}'/>" style="width:220px">

                <input type="text" name="hobbies" placeholder="Filter by Hobbies"
                       value="<c:out value='${param.hobbies}'/>" style="width:220px">

                <button type="submit">Search / Filter</button>
                <a class="btn" href="ProfileServlet?action=list">Reset</a>
                <a class="btn" href="addProfile.jsp">+ Add New</a>
            </form>

            <table>
                <tr>
                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Programme</th>
                    <th>Email</th>
                    <th>Hobbies</th>
                    <th>Introduction</th>
                    <th>Action</th>
                </tr>

                <c:forEach var="p" items="${profiles}">
                    <tr>
                        <td><c:out value="${p.studentID}"/></td>
                        <td><c:out value="${p.name}"/></td>
                        <td><c:out value="${p.programme}"/></td>
                        <td><c:out value="${p.email}"/></td>
                        <td><c:out value="${p.hobbies}"/></td>
                        <td><c:out value="${p.introduction}"/></td>
                        <td>
                            <a class="btn" href="ProfileServlet?action=view&id=${p.studentID}">View</a>
                            <a class="btn" href="ProfileServlet?action=edit&id=${p.studentID}">Edit</a>
                            <form action="ProfileServlet" method="post" style="display:inline"
                                  onsubmit="return confirm('Delete this profile?');">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id" value="${p.studentID}">
                                <button class="btn-red" type="submit">Delete</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>

                <c:if test="${empty profiles}">
                    <tr><td colspan="7">No profiles found.</td></tr>
                </c:if>
            </table>
        </div>
    </body>
</html>