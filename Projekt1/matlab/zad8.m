config; 

u_range = linspace(-1, 1, 1000);
K_wektor = zeros(size(u_range));

for i = 1:length(u_range)
    u_val = u_range(i);
    Ku_val = b0 * (alpha1 + 2*alpha2*u_val + 3*alpha3*u_val^2 + 4*alpha4*u_val^3);
    
    K_wektor(i) = Ku_val / a0;
end

fig = figure('Position', [150, 150, 700, 500]);
plot(u_range, K_wektor, 'k-', 'LineWidth', 2);
grid on;
xlabel('Punkt linearyzacji $\bar{u}$', 'Interpreter', 'latex');
ylabel('Wzmocnienie statyczne $K_{stat}(\bar{u})$', 'Interpreter', 'latex');
zapisz_wykres(fig, 'zad8_wzm_stat.pdf');
