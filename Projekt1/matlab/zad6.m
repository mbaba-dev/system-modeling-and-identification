config;

u_bar_vec = [-0.75, 0.0, 0.747352152360206]; 
skoki_vec = [0.05, 0.2, 0.7]; 

y_nielin_fun = @(u) (b0/a0) * (alpha1*u + alpha2*u^2 + alpha3*u^3 + alpha4*u^4);

t_step = 20; 
czas_symulacji = 150; 

for i = 1:length(u_bar_vec)
    u_bar = u_bar_vec(i);
    y_bar = y_nielin_fun(u_bar); 
    
    x1_0 = y_bar;
    x2_0 = a2 * x1_0;
    x3_0 = a1 * x1_0;
    
    Ku = b0 * (alpha1 + 2*alpha2*u_bar + 3*alpha3*u_bar^2 + 4*alpha4*u_bar^3);
    
    for j = 1:length(skoki_vec)
        du_wartosc = skoki_vec(j); 
        
        if u_bar > 0
            du = -du_wartosc;
        else
            du = du_wartosc;
        end

        out = sim('modele.slx', 'StopTime', num2str(czas_symulacji)); 
        
        fig = figure('Position', [100, 100, 800, 500]);
        plot(out.tout, out.y_nielin, 'b-', 'LineWidth', 1.5, 'DisplayName', 'Model nieliniowy');
        hold on;
        plot(out.tout, out.y_lin, 'r--', 'LineWidth', 1.5, 'DisplayName', 'Model zlinearyzowany');
        
        grid on;
        xlabel('t [s]');
        ylabel('y(t)');

        ylim([-2, 1.5]); 
        
        if (i == 1)
            legend('Location', 'northeast');
        else 
            legend('Location', 'southeast');
        end
        zapisz_wykres(fig, sprintf('zad6_odp_ubar%d_skok%d.pdf', i, j));
    end
end

disp('Wykonano 9 symulacji dla zadania 6.');