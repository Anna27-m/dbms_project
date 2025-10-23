package com.example.smartcity1.controller;

import com.example.smartcity1.model.Citizen;
import com.example.smartcity1.service.CitizenService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class HomeController {

    @Autowired
    private CitizenService citizenService;

    // Login page mapping
    @GetMapping("/")
    public String showLoginForm(Model model) {
        model.addAttribute("citizen", new Citizen());
        return "login"; // maps to login.jsp in /WEB-INF/views/
    }

    @PostMapping("/login")
    public String login(@ModelAttribute("citizen") Citizen citizen, Model model) {
        boolean exists = citizenService.validateCitizen(citizen.getEmail(), citizen.getPassword());
        if (exists) {
            return "redirect:/citizens";
        } else {
            model.addAttribute("error", "Invalid email or password!");
            return "login";
        }
    }

    // Register page mapping
    @GetMapping("/register")
    public String showRegisterForm(Model model) {
        model.addAttribute("citizen", new Citizen());
        return "register"; // maps to register.jsp in /WEB-INF/views/
    }

    @PostMapping("/register")
    public String registerCitizen(@ModelAttribute("citizen") Citizen citizen, Model model) {
        try {
            citizenService.registerCitizen(citizen);
        } catch (Exception e) {
            model.addAttribute("error", "Registration failed. Please try again!");
            return "register";
        }
        return "redirect:/citizens";
    }

    // View all citizens
    @GetMapping("/citizens")
    public String viewCitizens(Model model) {
        model.addAttribute("citizens", citizenService.listAllCitizens());
        return "citizens"; // maps to citizens.jsp in /WEB-INF/views/
    }
}
