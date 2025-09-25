package controller;

import java.sql.*;
import model.Food;

public class DBConnector {

    private static final String URL =
        "jdbc:mysql://localhost:3306/srikai?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
    private static final String USER = "appuser";   // <- user ที่คุณสร้าง
    private static final String PASS = "1234";      // <- password ที่คุณตั้ง

    private Connection getConn() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASS);
    }

    // insert
    public boolean insertNewFood(Food food) {
        String nutrient = (food.getNutrient() != null) ? String.join(",", food.getNutrient()) : null;
        String hotLevel = food.getHotLevel();
        String price = food.getPrice();

        String sql = "INSERT INTO food (name, type, nutrient, hotLevel, price) VALUES (?,?,?,?,?)";
        try (Connection con = getConn(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, food.getFoodName());
            ps.setString(2, food.getFoodType());
            ps.setString(3, nutrient);
            ps.setString(4, hotLevel);
            ps.setString(5, price);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // update
    public boolean editFood(Food food) {
        String nutrient = (food.getNutrient() != null) ? String.join(",", food.getNutrient()) : null;
        String hotLevel = food.getHotLevel();
        String price = food.getPrice();

        String sql = "UPDATE food SET name=?, type=?, nutrient=?, hotLevel=?, price=? WHERE id=?";
        try (Connection con = getConn(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, food.getFoodName());
            ps.setString(2, food.getFoodType());
            ps.setString(3, nutrient);
            ps.setString(4, hotLevel);
            ps.setString(5, price);
            ps.setInt(6, food.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // select all
    public String showAll() {
        StringBuilder sb = new StringBuilder();
        String sql = "SELECT id, name, type, nutrient, hotLevel, price FROM food ORDER BY id";
        try (Connection con = getConn(); Statement st = con.createStatement(); ResultSet rs = st.executeQuery(sql)) {
            sb.append("<table border='1'>");
            sb.append("<tr><th>ID</th><th>ชื่อ</th><th>ประเภท</th><th>สารอาหาร</th><th>เผ็ด</th><th>ราคา</th></tr>");
            while (rs.next()) {
                sb.append("<tr>")
                  .append("<td>").append(rs.getInt("id")).append("</td>")
                  .append("<td>").append(rs.getString("name")).append("</td>")
                  .append("<td>").append(rs.getString("type")).append("</td>")
                  .append("<td>").append(rs.getString("nutrient")).append("</td>")
                  .append("<td>").append(rs.getString("hotLevel")).append("</td>")
                  .append("<td>").append(rs.getString("price")).append("</td>")
                  .append("</tr>");
            }
            sb.append("</table>");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return sb.toString();
    }
}
