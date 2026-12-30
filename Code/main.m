clear;
clc;
N = 5;
b = 10.82; %Wing span of Cessna 177B
Vel = 230/3.6; %Cruise speed of Cessna 177B
rho = 1.125; %Air density 

Coeff = Get_coeff(N);
disp('Fourier coefficients (Coeff):')
disp(Coeff)

Gamma = Bound_vortex_dis(Coeff, N, b, Vel);
disp('Bound vortex circulation Gamma:')
disp(Gamma)

L_prime = rho*Vel*Gamma; %Lift per unit span (N/m)

%Spanwise coordinates
theta = linspace(0, pi, length(Gamma));
x = (b/2)*cos(theta);        
x = fliplr(x);
L_prime = fliplr(L_prime(:)');
disp('Lift per unit span (N/m):')
disp(L_prime)

%Shear force
V = zeros(size(x));

mid = floor((length(x)+1)/2);

%Right half 
for i = length(x)-1:-1:mid
    dx = x(i+1)-x(i);
    V(i) = V(i+1)+dx*(L_prime(i+1)+L_prime(i))/2;
end

%Left half 
for i = 2:mid
    dx = x(i)-x(i-1);
    V(i) = V(i-1)+dx*(L_prime(i)+L_prime(i-1))/2;
end
disp('Shear Force V (N):')
disp(V)

%Bending moment
M = zeros(size(x));

%Right half
for i = length(x)-1:-1:mid
    dx = x(i+1)-x(i);
    M(i) = M(i+1)+dx*(V(i+1)+V(i))/2;
end

%Left half
for i = 2:mid
    dx = x(i)-x(i-1);
    M(i) = M(i-1)+dx*(V(i)+V(i-1))/2;
end
disp('Bending Moment M (N·m):')
disp(M)

%PLOTS
figure;
subplot(3,1,1)
plot(x, L_prime)
grid on
legend('Lift', 'FontName', 'Courier', 'FontSize', 10, 'FontWeight', 'bold');
xlabel('x / m', 'FontName', 'Arial', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('L'' / N m^{-1}', 'FontName', 'Arial', 'FontSize', 12, 'FontWeight', 'bold');
title('Lift Distribution', 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');
set(gca,'XLim',[-b/2 b/2]);
set(gca,'XTick',[-b/2 0 b/2]);
set(gca,'XTickLabel',{'-b/2','0','b/2'});

subplot(3,1,2)
plot(x, V)
grid on
legend('Shear Force', 'FontName', 'Courier', 'FontSize', 10, 'FontWeight', 'bold');
xlabel('x / m', 'FontName', 'Arial', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('V / N', 'FontName', 'Arial', 'FontSize', 12, 'FontWeight', 'bold');
title('Shear Force Distribution', 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');
set(gca,'XLim',[-b/2 b/2]);
set(gca,'XTick',[-b/2 0 b/2]);
set(gca,'XTickLabel',{'-b/2','0','b/2'});

subplot(3,1,3)
plot(x, M)
grid on
legend('Bending Moment', 'FontName', 'Courier', 'FontSize', 10, 'FontWeight', 'bold');
xlabel('x / m', 'FontName', 'Arial', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('M / N m', 'FontName', 'Arial', 'FontSize', 12, 'FontWeight', 'bold');
title('Bending Moment Distribution', 'FontName', 'Times New Roman', 'FontSize', 14, 'FontWeight', 'bold');
set(gca,'XLim',[-b/2 b/2]);
set(gca,'XTick',[-b/2 0 b/2]);
set(gca,'XTickLabel',{'-b/2','0','b/2'});

