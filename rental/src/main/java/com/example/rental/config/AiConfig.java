package com.example.rental.config;

import com.example.rental.service.ai.ChatQueryTools;
import org.springframework.ai.chat.client.ChatClient;
import org.springframework.ai.chat.model.ChatModel;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class AiConfig {

    // Tạo chat client dựa trên model ai 
    @Bean
    public ChatClient chatClient(ChatModel chatModel, ChatQueryTools queryTools) {
        return ChatClient.builder(chatModel)
                .defaultTools(queryTools)
                .build();
    }
}
