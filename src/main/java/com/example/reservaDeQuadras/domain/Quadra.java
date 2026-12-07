package com.example.reservaDeQuadras.domain;

import lombok.AllArgsConstructor;
import lombok.EqualsAndHashCode;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@EqualsAndHashCode
public class Quadra {
    private Long id;
    private String nome;
    private String tipoPiso;
    private String modalidade;
    private BigDecimal valorPorHora;
    private boolean ativa;
}
