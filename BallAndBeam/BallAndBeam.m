% Limpar ambiente
clear; clc; close all;

% 1. Definir as funções de transferência
s = tf('s');

Gx = 0.29/s^2;
Cx = (23*s + 11.5)/(s + 4.5);
F = 0.5/(s + 0.5);

% 2. Sistema em malha fechada
Tmf = F * feedback(Cx*Gx, 1);

% 3. Carregar os dados experimentais
load('open_loop_ball.mat');

t = open_loop_ball.X.Data;
x = open_loop_ball.Y(3).Data;

% 4. Selecionar o intervalo desejado
ind = t > 52.25 & t < 60.1656;

t = t(ind);
t = t - t(1);
x = x(ind);

% 5. Simular a resposta em malha fechada
[y_mf, t_mf] = step(2*Tmf, t);
y_mf = y_mf - 1

% 6. Plotar os resultados
figure;

plot(t, x, 'b', 'LineWidth', 1.5);
hold on;

plot(t_mf, y_mf, 'r--', 'LineWidth', 1.5);

xlabel('Tempo (s)');
ylabel('Amplitude');

legend('Dados experimentais', 'Sistema em malha fechada');
grid on;