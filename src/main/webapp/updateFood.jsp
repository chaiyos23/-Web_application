<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="model.Food" %>

<%
    request.setCharacterEncoding("UTF-8");
    String id = request.getParameter("id");
    Food food = new Food();

    // debug id ที่รับมา
    out.println("<p style='color:red'>DEBUG: id = " + id + "</p>");

    if (id != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/srikai?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC",
                "appuser", "1234");

            PreparedStatement ps = con.prepareStatement("SELECT * FROM food WHERE id=?");
            ps.setInt(1, Integer.parseInt(id));
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                food.setId(rs.getInt("id"));
                food.setFoodName(rs.getString("name"));
                food.setFoodType(rs.getString("type"));
                food.setNutrient(rs.getString("nutrient") != null ? rs.getString("nutrient").split(",") : null);
                food.setHotLevel(rs.getString("hotLevel"));
                food.setPrice(rs.getString("price"));
            }

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace(); // แก้แล้ว: พิมพ์ไปที่ console
            out.println("<p style='color:red'>ERROR: " + e.getMessage() + "</p>");
        }
    }
%>

<!DOCTYPE html>
<html lang="th">
<head>
    <meta charset="UTF-8">
    <title>แก้ไขอาหาร</title>
</head>
<body>
    <h2>แก้ไขอาหาร</h2>

    <form action="AddNewFoodServlet" method="post">

        <input type="hidden" name="idUpdate" value="<%= food.getId() %>">

        <!-- ชื่อ -->
        ชื่อ: <input type="text" name="foodName" value="<%= food.getFoodName() != null ? food.getFoodName() : "" %>" required><br><br>

        <!-- ประเภท -->
        ประเภท:
        <select name="foodType">
            <option value="ต้ม" <%= "ต้ม".equals(food.getFoodType()) ? "selected" : "" %>>ต้ม</option>
            <option value="ผัด" <%= "ผัด".equals(food.getFoodType()) ? "selected" : "" %>>ผัด</option>
            <option value="แกง" <%= "แกง".equals(food.getFoodType()) ? "selected" : "" %>>แกง</option>
            <option value="ทอด" <%= "ทอด".equals(food.getFoodType()) ? "selected" : "" %>>ทอด</option>
            <option value="ยำ" <%= "ยำ".equals(food.getFoodType()) ? "selected" : "" %>>ยำ</option>
        </select><br><br>

        <!-- สารอาหาร -->
        สารอาหาร: <br>
        <%
            String[] nutrients = {"โปรตีน", "ไขมัน", "วิตามิน", "คาร์โบไฮเดรต"};
            java.util.List<String> currentNutri = food.getNutrient() != null ?
                java.util.Arrays.asList(food.getNutrient()) : java.util.Collections.emptyList();

            for (String n : nutrients) {
        %>
            <input type="checkbox" name="nutrient" value="<%= n %>"
                <%= currentNutri.contains(n) ? "checked" : "" %>> <%= n %>
        <%
            }
        %>
        <br><br>

        <!-- ความเผ็ด -->
        ความเผ็ด: <br>
        <input type="radio" name="hotLevel" value="ไม่เผ็ด" <%= "ไม่เผ็ด".equals(food.getHotLevel()) ? "checked" : "" %>> ไม่เผ็ด <br>
        <input type="radio" name="hotLevel" value="เผ็ดน้อย" <%= "เผ็ดน้อย".equals(food.getHotLevel()) ? "checked" : "" %>> เผ็ดน้อย <br>
        <input type="radio" name="hotLevel" value="เผ็ดมาก" <%= "เผ็ดมาก".equals(food.getHotLevel()) ? "checked" : "" %>> เผ็ดมาก <br><br>

        <!-- ราคา -->
        ราคา: <input type="text" name="foodPrice" value="<%= food.getPrice() != null ? food.getPrice() : "" %>" required><br><br>

        <input type="submit" value="บันทึกการแก้ไข">
    </form>

    <br>
    <a href="showAllFood.jsp">กลับไปหน้ารายการอาหาร</a>
</body>
</html>
