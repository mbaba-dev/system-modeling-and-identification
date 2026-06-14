config;

y_nielin = @(u) (b0/a0) * (alpha1.*u + alpha2.*u.^2 + alpha3.*u.^3 + alpha4.*u.^4);
K_wzm = @(u) (b0/a0) * (alpha1 + 2*alpha2.*u + 3*alpha3.*u.^2 + 4*alpha4.*u.^3);

coeff = [4*alpha4, 3*alpha3, 2*alpha2, alpha1];
r = roots(coeff);
u_peak = r(r > 0 & r < 1); 

u_bar_vec = [-0.75, 0.0, u_peak(1)]; 
u_range = linspace(-1, 1, 500);

for i = 1:length(u_bar_vec)
    u_bar = u_bar_vec(i);
    y_bar = y_nielin(u_bar);
    K = K_wzm(u_bar);
    
    fig = figure;
    plot(u_range, y_nielin(u_range), 'b-', 'DisplayName', 'Model nieliniowy'); 
    hold on;
    
    % --- POPRAWKA: Przecinek zamiast kropki + formatowanie LaTeX ---
    u_str = strrep(sprintf('%.2f', u_bar), '.', ',');
    display_name = sprintf('Model zlinearyzowany ($\\bar{u} = %s$)', u_str);
    
    y_lin = y_bar + K * (u_range - u_bar);
    plot(u_range, y_lin, 'r--', 'DisplayName', display_name);
    plot(u_bar, y_bar, 'ko', 'MarkerSize', 6, 'MarkerFaceColor', 'k', 'HandleVisibility', 'off');
    
    grid on;
    xlabel('$u$', 'Interpreter', 'latex');
    ylabel('$y(u)$', 'Interpreter', 'latex');
    
    % --- POPRAWKA: Wymuszenie interpretera LaTeX w legendzie ---
    legend('Location', 'best', 'Interpreter', 'latex');
    
    zapisz_wykres(fig, sprintf('zad3_wykres_ubar%d.pdf', i));
end