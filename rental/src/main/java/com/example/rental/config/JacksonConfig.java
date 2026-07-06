package com.example.rental.config;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class JacksonConfig {
    //chuyển đối tượng java thành json và ngược lại 
    @Bean
    public ObjectMapper objectMapper() {
        return new ObjectMapper();
    }
}
