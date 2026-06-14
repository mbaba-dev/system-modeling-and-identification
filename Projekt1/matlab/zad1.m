config;

u = linspace(-1, 1, 500); 
y = (b0/a0) * (alpha1.*u + alpha2.*u.^2 + alpha3.*u.^3 + alpha4.*u.^4);

fig = figure;
plot(u, y);
grid on;
xlabel('$u$');
ylabel('$y(u)$');

zapisz_wykres(fig, 'zad1_charakterystyka_statyczna.pdf');