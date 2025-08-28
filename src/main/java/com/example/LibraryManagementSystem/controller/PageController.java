package com.example.LibraryManagementSystem.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class PageController {
    @GetMapping("/library")
    public String login( ){
        return "redirect:/LibSysten.html";
    }

}
