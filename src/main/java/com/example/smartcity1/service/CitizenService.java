package com.example.smartcity1.service;

import com.example.smartcity1.model.Citizen;
import com.example.smartcity1.repository.CitizenRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CitizenService {

    @Autowired
    private CitizenRepository citizenRepository;

    public void registerCitizen(Citizen citizen) {
        citizenRepository.save(citizen);
    }

    public List<Citizen> listAllCitizens() {
        return citizenRepository.findAll();
    }

    public boolean validateCitizen(String email, String password) {
        Citizen c = citizenRepository.findByEmail(email);
        return c != null && c.getPassword().equals(password);
    }

    public boolean existsByEmail(String email) {
        return citizenRepository.findByEmail(email) != null;
    }
}
