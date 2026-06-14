u_bar_vec = [-0.75, 0.0, 0.75];

disp('--- WYNIKI DLA 3 PUNKTÓW LINEARYZACJI ---');

for i = 1:length(u_bar_vec)
    u_bar = u_bar_vec(i);
    
    Ku = b0 * (alpha1 + 2*alpha2*u_bar + 3*alpha3*u_bar^2 + 4*alpha4*u_bar^3);
    K_trans = Ku / a0;

    K_statyczne = (b0/a0) * (alpha1 + 2*alpha2*u_bar + 3*alpha3*u_bar^2 + 4*alpha4*u_bar^3);
    
    fprintf('\nPunkt linearyzacji u_bar = %.2f\n', u_bar);
    fprintf('  Wzmocnienie z transmitancji G(0) = %f\n', K_trans);
    fprintf('  Wzmocnienie z modelu stat. y''(u) = %f\n', K_statyczne);
end
disp('-----------------------------------------');