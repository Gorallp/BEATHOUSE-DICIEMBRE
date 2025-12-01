package com.beathouse.rest;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class PagoController {

    @GetMapping("/hola")
    public String hola() {
        return "API funcionando correctamente 🚀";
    }
}
