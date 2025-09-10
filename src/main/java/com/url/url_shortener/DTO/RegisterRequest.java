package com.url.url_shortener.DTO;

import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.Set;


@Data
@NoArgsConstructor
public class RegisterRequest {
    private String username;
    private String email;
    private Set<String> role;
    private String password;
}
