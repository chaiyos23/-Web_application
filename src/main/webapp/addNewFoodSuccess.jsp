<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.Food" %>
<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>เพิ่มอาหารสำเร็จ</title>
</head>
<body>
  <h2>เพิ่มข้อมูลอาหารสำเร็จ</h2>
  <%
    Food food = (Food) session.getAttribute("toJspp");
  %>
  ชื่อ: <%= (food != null) ? food.getFoodName() : "" %><br>
  ประเภท: <%= (food != null) ? food.getFoodType() : "" %><br>
  สารอาหาร: <%= (food != null && food.getNutrient()!=null) ? String.join(",", food.getNutrient()) : "" %><br>
  ความเผ็ด: <%= (food != null) ? food.getHotLevel() : "" %><br>
  ราคา: <%= (food != null) ? food.getPrice() : "" %><br>
  <br>
  <a href="index.html">กลับหน้าแรก</a>
</body>
</html>
