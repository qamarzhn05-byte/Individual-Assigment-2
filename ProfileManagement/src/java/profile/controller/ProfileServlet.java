/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package profile.controller;

/**
 *
 * @author User
 */
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import profile.bean.ProfileBean;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet{
    private static final String URL = "jdbc:derby://localhost:1527/StudentProfilesDB";
    private static final String USER = "app";
    private static final String PASSWORD = "app";
    
    private Connection getConnection() throws Exception {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
    
    private ProfileBean readForm(HttpServletRequest request) {
        ProfileBean p = new ProfileBean();
        p.setStudentID(request.getParameter("studentID"));
        p.setName(request.getParameter("name"));
        p.setProgramme(request.getParameter("programme"));
        p.setEmail(request.getParameter("email"));
        p.setHobbies(request.getParameter("hobbies"));
        p.setIntroduction(request.getParameter("introduction"));
        return p;
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try (Connection con = getConnection()) {

            if ("edit".equals(action)) {
                PreparedStatement ps = con.prepareStatement("SELECT * FROM Profile WHERE studentID = ?");
                ps.setString(1, request.getParameter("id"));
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    ProfileBean p = new ProfileBean();
                    p.setStudentID(rs.getString("studentID"));
                    p.setName(rs.getString("name"));
                    p.setProgramme(rs.getString("programme"));
                    p.setEmail(rs.getString("email"));
                    p.setHobbies(rs.getString("hobbies"));
                    p.setIntroduction(rs.getString("introduction"));
                    request.setAttribute("profile", p);
                }
                request.getRequestDispatcher("editProfile.jsp").forward(request, response);
            
            } else if ("view".equals(action)) {
                PreparedStatement ps = con.prepareStatement("SELECT * FROM Profile WHERE studentID = ?");
                ps.setString(1, request.getParameter("id"));
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    ProfileBean p = new ProfileBean();
                    p.setStudentID(rs.getString("studentID"));
                    p.setName(rs.getString("name"));
                    p.setProgramme(rs.getString("programme"));
                    p.setEmail(rs.getString("email"));
                    p.setHobbies(rs.getString("hobbies"));
                    p.setIntroduction(rs.getString("introduction"));
                    request.setAttribute("profile", p);
                }
                request.getRequestDispatcher("studentProfile.jsp").forward(request, response);

            } else {
                String keyword = request.getParameter("keyword");
                String programme = request.getParameter("programme");
                String hobbies = request.getParameter("hobbies");
                
                String sql = "SELECT * FROM Profile WHERE 1=1";
                List<String> params = new ArrayList<String>();
                
                if (keyword != null && !keyword.trim().isEmpty()) {
                    sql += " AND (studentID LIKE ? OR UPPER(name) LIKE ?)";
                    params.add("%" + keyword.trim() + "%");
                    params.add("%" + keyword.trim().toUpperCase() + "%");
                }
                if (programme != null && !programme.trim().isEmpty()) {
                    sql += " AND UPPER(programme) LIKE ?";
                    params.add("%" + programme.trim().toUpperCase() + "%");
                }
                if (hobbies != null && !hobbies.trim().isEmpty()) {
                    sql += " AND UPPER(hobbies) LIKE ?";
                    params.add("%" + hobbies.trim().toUpperCase() + "%");
                }
                
                PreparedStatement ps = con.prepareStatement(sql);
                for (int i = 0; i < params.size(); i++) {
                    ps.setString(i + 1, params.get(i));
                }
                ResultSet rs = ps.executeQuery();

                List<ProfileBean> list = new ArrayList<ProfileBean>();
                while (rs.next()) {
                    ProfileBean p = new ProfileBean();
                    p.setStudentID(rs.getString("studentID"));
                    p.setName(rs.getString("name"));
                    p.setProgramme(rs.getString("programme"));
                    p.setEmail(rs.getString("email"));
                    p.setHobbies(rs.getString("hobbies"));
                    p.setIntroduction(rs.getString("introduction"));
                    list.add(p);
                }
                request.setAttribute("profiles", list);
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }

            } catch (Exception e) {
                request.setAttribute("error", "Error: " + e.getMessage());
                request.setAttribute("profiles", new ArrayList<ProfileBean>());
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try (Connection con = getConnection()) {

            if ("save".equals(action)) {
                ProfileBean p = readForm(request);
                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction) VALUES (?,?,?,?,?,?)");
                ps.setString(1, p.getStudentID());
                ps.setString(2, p.getName());
                ps.setString(3, p.getProgramme());
                ps.setString(4, p.getEmail());
                ps.setString(5, p.getHobbies());
                ps.setString(6, p.getIntroduction());
                ps.executeUpdate();

                request.setAttribute("profile", p);
                request.getRequestDispatcher("profile.jsp").forward(request, response);

            } else if ("update".equals(action)) {
                ProfileBean p = readForm(request);
                PreparedStatement ps = con.prepareStatement(
                    "UPDATE Profile SET name=?, programme=?, email=?, hobbies=?, introduction=? WHERE studentID=?");
                ps.setString(1, p.getName());
                ps.setString(2, p.getProgramme());
                ps.setString(3, p.getEmail());
                ps.setString(4, p.getHobbies());
                ps.setString(5, p.getIntroduction());
                ps.setString(6, p.getStudentID());
                ps.executeUpdate();
                response.sendRedirect("ProfileServlet?action=list");

            } else if ("delete".equals(action)) {
                PreparedStatement ps = con.prepareStatement("DELETE FROM Profile WHERE studentID = ?");
                ps.setString(1, request.getParameter("id"));
                ps.executeUpdate();
                response.sendRedirect("ProfileServlet?action=list");
            }

        } catch (Exception e) {
            // e.g. duplicate Student ID or database not started
            request.setAttribute("error", "Error: " + e.getMessage());
            request.getRequestDispatcher("addProfile.jsp").forward(request, response);
        }
    }
}
