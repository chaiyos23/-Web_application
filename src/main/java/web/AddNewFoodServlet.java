package web;

import controller.DBConnector;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import model.Food;

@WebServlet("/AddNewFoodServlet")
public class AddNewFoodServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");
        processRequest(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }

    private void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("idUpdate");
        String foodName = request.getParameter("foodName");
        String foodType = request.getParameter("foodType");
        String[] nutrient = request.getParameterValues("nutrient");
        String hotLevel = request.getParameter("hotLevel");
        String price = request.getParameter("foodPrice");

        DBConnector db = new DBConnector();
        Food food = new Food();
        food.setFoodName(foodName);
        food.setFoodType(foodType);
        food.setNutrient(nutrient);
        food.setHotLevel(hotLevel);
        food.setPrice(price);

        if (id != null && !id.isBlank()) {
            food.setId(Integer.parseInt(id));
            db.editFood(food);
        } else {
            db.insertNewFood(food);
        }

        HttpSession session = request.getSession();
        session.setAttribute("toJspp", food);
        request.getRequestDispatcher("/addNewFoodSuccess.jsp").forward(request, response);
    }
}
