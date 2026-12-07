package com.example.reservaDeQuadras.domain;

import lombok.AllArgsConstructor;
import lombok.EqualsAndHashCode;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode
public class Pessoa {
    private Long id;
    private String nome;
    private String cpf;
    private String email;
    private String telefone;
}
