config;

y_nielin_fun = @(u) (b0/a0) * (alpha1*u + alpha2*u^2 + alpha3*u^3 + alpha4*u^4);

u_bar_vec = [-0.6, 0.4, 0.8]; 
du = 0.1; 

t_step = 20; 
czas_symulacji = 150;

for i = 1:length(u_bar_vec)
    u_bar = u_bar_vec(i);
    y_bar = y_nielin_fun(u_bar); 
    
    x1_0 = y_bar;
    x2_0 = a2 * x1_0;
    x3_0 = a1 * x1_0;
    
    Ku = b0 * (alpha1 + 2*alpha2*u_bar + 3*alpha3*u_bar^2 + 4*alpha4*u_bar^3);
    
    u_start = u_bar;
    u_final = u_bar + du;
    
    out = sim('modele_dodatkowe.slx', 'StopTime', num2str(czas_symulacji)); 
    
    fig = figure('Position', [100 + i*50, 100 + i*50, 800, 500]);
    
    % --- POPRAWKA: Użycie \`n do bezpiecznego wygenerowania litery "ń" ---
    plot(out.tout, out.y_stan, 'b-', 'LineWidth', 4, 'DisplayName', 'Przestrze\''n stanu (Integratory)');
    hold on;
    
    plot(out.tout, out.y_trans, 'r--', 'LineWidth', 2, 'DisplayName', 'Transmitancja $G(s)$');
    
    grid on;
    
    % --- POPRAWKA: Usunięcie słowa z "ś" i bezpieczny interpreter LaTeX ---
    xlabel('Czas $t$ [s]', 'Interpreter', 'latex');
    ylabel('$y(t)$', 'Interpreter', 'latex');
    legend('Location', 'best', 'Interpreter', 'latex');
    
    max_error = max(abs(out.y_stan - out.y_trans));
    fprintf('Błąd między modelami dla u_bar = %.2f wynosi: %e\n', u_bar, max_error);
    zapisz_wykres(fig, sprintf('zad_dodatkowe_%d.pdf', i));
end