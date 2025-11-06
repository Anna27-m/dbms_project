package com.example.smartcity1.controller;

import com.example.smartcity1.model.Citizen;
import com.example.smartcity1.service.CitizenService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import com.example.smartcity1.model.Service;
import com.example.smartcity1.service.ServiceService;
import java.util.List;


import java.util.Optional;

@Controller
public class HomeController {

    @Autowired
    private CitizenService citizenService;

    // Login page mapping
    @GetMapping("/")
    public String showLoginForm(Model model) {
        model.addAttribute("citizen", new Citizen());
        return "login";
    }

    @PostMapping("/login")
    public String login(@ModelAttribute("citizen") Citizen citizen, Model model, HttpSession session) {
        Optional<Citizen> loggedInCitizen = citizenService.findByEmailAndPassword(citizen.getEmail(), citizen.getPassword());
        if (loggedInCitizen.isPresent()) {
            // Store citizen in session
            session.setAttribute("loggedInCitizen", loggedInCitizen.get());
            return "redirect:/profile";
        } else {
            model.addAttribute("error", "Invalid email or password!");
            return "login";
        }
    }

    // Logout
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    // Profile page
    @GetMapping("/profile")
    public String showProfile(HttpSession session, Model model) {
        Citizen citizen = (Citizen) session.getAttribute("loggedInCitizen");
        if (citizen == null) {
            return "redirect:/";
        }
        model.addAttribute("citizen", citizen);
        return "profile";
    }

    // Services page (placeholder for now)
    @GetMapping("/services")
    public String showServices(HttpSession session, Model model) {
        Citizen citizen = (Citizen) session.getAttribute("loggedInCitizen");
        if (citizen == null) {
            return "redirect:/";
        }
        model.addAttribute("citizen", citizen);
        return "services";
    }

    // Register page mapping
    @GetMapping("/register")
    public String showRegisterForm(Model model) {
        model.addAttribute("citizen", new Citizen());
        model.addAttribute("isUpdate", false);
        return "register";
    }

    @PostMapping("/register")
    public String registerCitizen(@ModelAttribute("citizen") Citizen citizen, Model model) {
        try {
            citizenService.registerCitizen(citizen);
            return "redirect:/";
        } catch (Exception e) {
            model.addAttribute("error", "Registration failed. Please try again!");
            model.addAttribute("isUpdate", false);
            return "register";
        }
    }

    // Edit citizen from profile - shows register form with pre-filled data
    @GetMapping("/edit-profile")
    public String showEditProfileForm(HttpSession session, Model model) {
        Citizen citizen = (Citizen) session.getAttribute("loggedInCitizen");
        if (citizen == null) {
            return "redirect:/";
        }
        model.addAttribute("citizen", citizen);
        model.addAttribute("isUpdate", true);
        model.addAttribute("isProfile", true);
        return "register";
    }

    // Edit citizen (admin function) - shows register form with pre-filled data
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable("id") Long id, Model model) {
        Optional<Citizen> citizen = citizenService.findCitizenById(id);
        if (citizen.isPresent()) {
            model.addAttribute("citizen", citizen.get());
            model.addAttribute("isUpdate", true);
            model.addAttribute("isProfile", false);
            return "register";
        } else {
            model.addAttribute("error", "Citizen not found!");
            return "redirect:/citizens";
        }
    }

    // Update citizen
    @PostMapping("/update/{id}")
    public String updateCitizen(@PathVariable("id") Long id, 
                                @ModelAttribute("citizen") Citizen citizen, 
                                Model model,
                                HttpSession session,
                                @RequestParam(required = false) String returnToProfile) {
        try {
            Citizen updated = citizenService.updateCitizen(id, citizen);
            if (updated != null) {
                // Update session if editing own profile
                Citizen loggedInCitizen = (Citizen) session.getAttribute("loggedInCitizen");
                if (loggedInCitizen != null && loggedInCitizen.getId().equals(id)) {
                    session.setAttribute("loggedInCitizen", updated);
                    return "redirect:/profile";
                }
                
                // Otherwise return to profile or citizens list
                if ("true".equals(returnToProfile)) {
                    return "redirect:/profile";
                }
                return "redirect:/citizens";
            } else {
                model.addAttribute("error", "Update failed. Citizen not found!");
                model.addAttribute("isUpdate", true);
                return "register";
            }
        } catch (Exception e) {
            model.addAttribute("error", "Update failed. Please try again!");
            model.addAttribute("isUpdate", true);
            return "register";
        }
    }

    // Delete citizen
    @GetMapping("/delete/{id}")
    public String deleteCitizen(@PathVariable("id") Long id, Model model) {
        boolean deleted = citizenService.deleteCitizen(id);
        if (!deleted) {
            model.addAttribute("error", "Failed to delete citizen!");
        }
        return "redirect:/citizens";
    }

    // View all citizens (admin view)
    @GetMapping("/citizens")
    public String viewCitizens(Model model, HttpSession session) {
        Citizen citizen = (Citizen) session.getAttribute("loggedInCitizen");
        if (citizen == null) {
            return "redirect:/";
        }
        model.addAttribute("citizens", citizenService.listAllCitizens());
        return "citizens";
    }

    @Autowired
private ServiceService serviceService;

// Hospital service page
@GetMapping("/services/hospital")
public String showHospitals(HttpSession session, Model model) {
    Citizen citizen = (Citizen) session.getAttribute("loggedInCitizen");
    if (citizen == null) {
        return "redirect:/";
    }
    ///////////////////////**********//////////////////////
    List<Service> hospitals = serviceService.getServicesByType("hospital");
    model.addAttribute("services", hospitals);
    model.addAttribute("serviceTitle", "Hospital Services");
    model.addAttribute("serviceType", "hospital");
    model.addAttribute("citizen", citizen);
    
    return "service-details";
}

// Transport service page
@GetMapping("/services/transport")
public String showTransport(HttpSession session, Model model) {
    Citizen citizen = (Citizen) session.getAttribute("loggedInCitizen");
    if (citizen == null) {
        return "redirect:/";
    }
    
    List<Service> transport = serviceService.getServicesByType("transport");
    model.addAttribute("services", transport);
    model.addAttribute("serviceTitle", "Transport Services");
    model.addAttribute("serviceType", "transport");
    model.addAttribute("citizen", citizen);
    
    return "service-details";
}
}