<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>

<%
    request.setCharacterEncoding("UTF-8");

    String url = "jdbc:mysql://localhost:3306/srikai?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
    String user = "appuser";
    String pass = "1234";

    Connection con = null;
    Statement st = null;
    ResultSet rs = null;
%>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <title>รายการอาหารทั้งหมด</title>
</head>
<body>
    <h2>รายการอาหารทั้งหมด</h2>

    <table border="1" cellpadding="5">
        <tr>
            <th>ID</th>
            <th>ชื่อ</th>
            <th>ประเภท</th>
            <th>สารอาหาร</th>
            <th>ความเผ็ด</th>
            <th>ราคา</th>
            <th>แก้ไข</th>
        </tr>

        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection(url, user, pass);
                st = con.createStatement();
                rs = st.executeQuery("SELECT id, name, type, nutrient, hotLevel, price FROM food ORDER BY id");

                while (rs.next()) {
        %>
                    <tr>
                        <td><%= rs.getInt("id") %></td>
                        <td><%= rs.getString("name") %></td>
                        <td><%= rs.getString("type") %></td>
                        <td><%= rs.getString("nutrient") %></td>
                        <td><%= rs.getString("hotLevel") %></td>
                        <td><%= rs.getString("price") %></td>
                        <td>
                            <a href="updateFood.jsp?id=<%= rs.getInt("id") %>">แก้ไข</a>
                        </td>
                    </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='7'>ERROR: " + e.getMessage() + "</td></tr>");
                e.printStackTrace();
            } finally {
                if (rs != null) try { rs.close(); } catch (Exception ignored) {}
                if (st != null) try { st.close(); } catch (Exception ignored) {}
                if (con != null) try { con.close(); } catch (Exception ignored) {}
            }
        %>
    </table>

    <br>
    <a href="index.html">กลับหน้าแรก</a>
</body>
</html>
