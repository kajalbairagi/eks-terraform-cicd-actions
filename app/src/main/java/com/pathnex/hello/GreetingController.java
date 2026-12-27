package com.pathnex.hello;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class GreetingController {
    private final GreetingService greetingService;

    public GreetingController(GreetingService greetingService) {
        this.greetingService = greetingService;
    }

    @GetMapping("/")
    public String home() {
        return greetingService.getGreeting();
    }

    @GetMapping("/health")
    public String health() {
        return "Im UP and Running !!!!";
    }
}
