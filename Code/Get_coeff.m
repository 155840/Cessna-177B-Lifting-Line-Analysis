function Coeff = Get_coeff(N, CLa, b, c, alpha_inf)

if ~exist('N','var') || isempty(N)
    N = 5; %Number of stations
end

if ~exist('CLa','var') || isempty(CLa)
    CLa = 2*pi; %Lift curve slope (NACA 2415/2412)
end

if ~exist('b','var') || isempty(b)
    b = 10.82; %Wing span of Cessna 177B
end

if ~exist('c','var') || isempty(c)
    c = (1.68+1.22)/2; %Mean chord length
end

theta = zeros(N,1); %theta values
for k = 1:N
    theta(k) = k*pi/(N+1);
end

if ~exist('alpha_inf','var') || isempty(alpha_inf)
    alpha_twist = 3.5 + (0.5 - 3.5) * abs(cos(theta));
    alpha_L0    = -2.0 + (-1.5 + 2.0) * abs(cos(theta));
    alpha_inf = deg2rad(alpha_twist - alpha_L0);
end


RHS = alpha_inf(:); %right-hand side vector, ensure column vector




A = zeros(N,N); %Initialize coefficient matrix

for i = 1:N %Build coefficient matrix A
    for j = 1:N
        A(i,j) = (4*b/(CLa*c))*sin(j*theta(i))+(j*sin(j*theta(i))/sin(theta(i)));
    end
end

Coeff = A\RHS;

end
