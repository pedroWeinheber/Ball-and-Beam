# Controle em cascata da bancada Ball and Beam (TecQuipment)

Projeto de controle da bancada **Ball and Beam** da TecQuipment, desenvolvido na disciplina de controle da PUCPR. O objetivo é posicionar a bola ao longo da barra usando um **controle em cascata**: uma malha interna que controla o ângulo da barra e uma malha externa que controla a posição da bola.

Feito em **MATLAB/Simulink**.

<img width="2042" height="761" alt="image" src="https://github.com/user-attachments/assets/f153304f-ccc9-4960-839d-671fb5569f21" />


## Resultados (simulação)

| Métrica | Valor |
| --- | --- |
| Tempo de acomodação | 5,5 s |
| Sobressinal | 0% |
| Pico do sinal de controle | 0,89 |
| Margem de fase | 53,1° em 1,49 rad/s |
| Margem de ganho | infinita |

## Como funciona

O sistema tem duas malhas aninhadas:

- **Malha interna (ângulo da barra):** controlador proporcional **Cθ**.
- **Malha externa (posição da bola):** controlador **Cx** com **avanço de fase** e um **pré-filtro F(s)** na referência.

A planta externa foi modelada como um duplo integrador:

```
Gx(s) = 0,29 / s²
```

**Por que cascata?** Separar as malhas deixa a malha interna rápida e simples de ajustar, de modo que a malha externa enxergue uma dinâmica mais fácil de controlar. **Por que avanço de fase?** A planta externa é um duplo integrador, que sozinho tem margem de fase nula. O compensador de avanço adiciona fase na frequência de cruzamento e traz a margem para 53,1°. **Por que o pré-filtro?** Ele suaviza a referência, o que ajuda a eliminar o sobressinal e a reduzir o pico do sinal de controle.

## Estrutura do repositório

ball-and-beam/
├── README.md
├── BallAndBeam.docx               # gráficos e imagens dos resultados
└── BallAndBeam
    ├── BallAndBeam.m              # projeto do controlador, filtro e plotagem do gráfico de referência e calculado
    ├── BallAndBeamSimulink.slx    #Projeto em malha fechada com scope para visualização em tempo real da resposta ao degrau
    └──open_loop_ball.mat          #Degrau de referência usado de base para cálculos

## Como executar

1. Abra o MATLAB e entre na pasta do projeto.
2. Execute o script de projeto dos controladores: BallAndBeam.m.
3. Abra o modelo do Simulink: BallAndBeamSimulink.slx e rode a simulação.

**Requisitos:** MATLAB R2026a e Simulink com Control System Toolbox.

## O que aprendi

- Modelagem de uma planta a partir de dados da bancada.
- Projeto de controle em cascata e de compensador de avanço de fase.
- Análise de margens de ganho e de fase para verificar a robustez.
- Uso de pré-filtro para melhorar a resposta a referências do tipo degrau.

## Autoria

Pedro Weinheber Pereira, Engenharia de Computação, PUCPR.

[LinkedIn](https://linkedin.com/in/pedroweinpereira)
