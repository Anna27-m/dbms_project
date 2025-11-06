package com.example.smartcity1.service;

import com.example.smartcity1.model.Citizen;
import com.example.smartcity1.repository.CitizenRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;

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
        Citizen c = citizenRepository.findByEmail(email).orElse(null);
        return c != null && c.getPassword().equals(password);
    }

    // NEW METHOD: Find citizen by email and password (returns the citizen object)
    public Optional<Citizen> findByEmailAndPassword(String email, String password) {
        Optional<Citizen> citizen = citizenRepository.findByEmail(email);
        if (citizen.isPresent() && citizen.get().getPassword().equals(password)) {
            return citizen;
        }
        return Optional.empty();
    }

    public boolean existsByEmail(String email) {
        return citizenRepository.findByEmail(email).isPresent();
    }

    // Find citizen by ID
    public Optional<Citizen> findCitizenById(Long id) {
        return citizenRepository.findById(id);
    }

    // Update citizen
    public Citizen updateCitizen(Long id, Citizen updatedCitizen) {
        Optional<Citizen> existingCitizen = citizenRepository.findById(id);
        if (existingCitizen.isPresent()) {
            Citizen citizen = existingCitizen.get();
            citizen.setName(updatedCitizen.getName());
            citizen.setAge(updatedCitizen.getAge());
            citizen.setGender(updatedCitizen.getGender());
            citizen.setAddress(updatedCitizen.getAddress());
            citizen.setEmail(updatedCitizen.getEmail());
            
            // Only update password if a new one is provided
            if (updatedCitizen.getPassword() != null && !updatedCitizen.getPassword().isEmpty()) {
                citizen.setPassword(updatedCitizen.getPassword());
            }
            
            return citizenRepository.save(citizen);
        }
        return null;
    }

    // Delete citizen
    public boolean deleteCitizen(Long id) {
        if (citizenRepository.existsById(id)) {
            citizenRepository.deleteById(id);
            return true;
        }
        return false;
    }
}