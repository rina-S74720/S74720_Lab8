package com.DAO;

import com.Model.Car;
import java.sql.*;
import java.util.*;

public class CarDAO {

    private String jdbcURL
            = "jdbc:mysql://localhost:3307/carshop";

    private String jdbcUsername = "root";
    private String jdbcPassword = "";

    private static final String INSERT_CAR
            = "INSERT INTO CarPricelist(Brand,Model,Cyclinder,Price) VALUES(?,?,?,?)";

    private static final String SELECT_ALL
            = "SELECT * FROM CarPricelist";

    private static final String DELETE
            = "DELETE FROM CarPricelist WHERE Car_id=?";

    private static final String SELECT_BY_ID
            = "SELECT * FROM CarPricelist WHERE Car_id=?";

    private static final String UPDATE
            = "UPDATE CarPricelist SET Brand=?,Model=?,Cyclinder=?,Price=? WHERE Car_id=?";

    protected Connection getConnection() {

        Connection connection = null;

        try {

            Class.forName("com.mysql.jdbc.Driver");

            connection = DriverManager.getConnection(
                    jdbcURL,
                    jdbcUsername,
                    jdbcPassword);

        } catch (Exception e) {
            e.printStackTrace();
        }

        return connection;
    }

    public void insertCar(Car car) {

        try (Connection connection = getConnection(); PreparedStatement statement
                = connection.prepareStatement(INSERT_CAR)) {

            statement.setString(1, car.getBrand());
            statement.setString(2, car.getModel());
            statement.setInt(3, car.getCyclinder());
            statement.setDouble(4, car.getPrice());

            statement.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Car> selectAllCars() {

        List<Car> cars = new ArrayList<>();

        try (Connection connection = getConnection(); PreparedStatement statement
                = connection.prepareStatement(SELECT_ALL)) {

            ResultSet rs = statement.executeQuery();

            while (rs.next()) {

                int id = rs.getInt("Car_id");
                String brand = rs.getString("Brand");
                String model = rs.getString("Model");
                int cyclinder = rs.getInt("Cyclinder");
                double price = rs.getDouble("Price");

                cars.add(
                        new Car(
                                id,
                                brand,
                                model,
                                cyclinder,
                                price));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return cars;
    }
}
