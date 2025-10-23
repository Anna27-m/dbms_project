package com.example.smartcity1.dao;

import com.example.smartcity1.model.Citizen;
import org.springframework.stereotype.Repository;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@Repository
public class CitizenDAO {
    private final String URL = "jdbc:mysql://localhost:3306/smartcity";
    private final String USER = "root";
    private final String PASSWORD = "Admin@123";

    private Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }

    public void saveCitizen(Citizen citizen) {
        String sql = "INSERT INTO citizen (c_name, age, gender, address) VALUES (?, ?, ?, ?)";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, citizen.getName());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Citizen> getAllCitizens() {
        List<Citizen> list = new ArrayList<>();
        String sql = "SELECT * FROM citizen";
        try (Connection con = getConnection(); PreparedStatement ps = con.prepareStatement(sql); ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Citizen c = new Citizen();
                c.setId((long) rs.getInt("id"));
                c.setName(rs.getString("name"));
                c.setAge(rs.getInt("age"));
                c.setGender(rs.getString("gender"));
                c.setAddress(rs.getString("address"));
                list.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
