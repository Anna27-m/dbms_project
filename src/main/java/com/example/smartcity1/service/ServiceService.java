package com.example.smartcity1.service;

import com.example.smartcity1.model.Service;
import com.example.smartcity1.repository.ServiceRepository;
import org.springframework.beans.factory.annotation.Autowired;

import java.util.List;

@org.springframework.stereotype.Service
public class ServiceService {

    @Autowired
    private ServiceRepository serviceRepository;

    public List<Service> getServicesByType(String serviceType) {
        return serviceRepository.findByServiceType(serviceType);
    }

    public List<Service> getAllServices() {
        return serviceRepository.findAll();
    }
}