function Gamma = Bound_vortex_dis(Coeff, N, b, Vel)

if ~exist('N','var') || isempty(N)
    N = length(Coeff); %Number of stations
end

if ~exist('b','var') || isempty(b)
    b = 10.82; %Wing span of Cessna 177B 
end

if ~exist('Vel','var') || isempty(Vel)
    Vel = 230/3.6;  %Cruise speed of Cessna 177B converted to m/s
end


theta = zeros(N,1);
for k = 1:N
    theta(k) = k*pi/(N+1);
end

Gamma_int = zeros(N,1);
for i = 1:N
    s = 0;
    for j = 1:N
        s = s+Coeff(j)*sin(j*theta(i));
    end
    Gamma_int(i) = 2*b*Vel*s;
end


Gamma = [0; Gamma_int; 0]; %Gamma = 0 at wing tips

end
