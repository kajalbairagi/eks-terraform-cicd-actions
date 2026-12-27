package com.pathnex.hello;

import org.springframework.stereotype.Service;

@Service
public class GreetingService {
    public String getGreeting() {
        return "Hello from Java application running on Amazon EKS!";
    }
}
