package com.pathnex.hello;

import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class GreetingServiceTest {
    @Test
    void returnsExpectedGreeting() {
        GreetingService service = new GreetingService();
        assertEquals(
            "Hello from Java application running on Amazon EKS!",
            service.getGreeting()
        );
    }
}
