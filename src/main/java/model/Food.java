package model;

public class Food {
    private int id;
    private String foodName;
    private String foodType;
    private String[] nutrient;
    private String hotLevel;
    private String price;

    // id
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    // name
    public String getFoodName() { return foodName; }
    public void setFoodName(String foodName) { this.foodName = foodName; }

    // type
    public String getFoodType() { return foodType; }
    public void setFoodType(String foodType) { this.foodType = foodType; }

    // nutrient
    public String[] getNutrient() { return nutrient; }
    public void setNutrient(String[] nutrient) { this.nutrient = nutrient; }

    // hotLevel
    public String getHotLevel() { return hotLevel; }
    public void setHotLevel(String hotLevel) { this.hotLevel = hotLevel; }

    // price
    public String getPrice() { return price; }
    public void setPrice(String price) { this.price = price; }
}
