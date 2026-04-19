function F_out = initialization_F(F, Omega)
%
data = F(Omega); % known data
for k = 2:length(Omega)
    inter = Omega(k)-Omega(k-1);
    if inter > 1
        x0 = Omega(k-1)+1;
        y0 = Omega(k)-1;
        meank = (data(k) + data(k-1))/2;
        F(x0:y0) = meank;        
    end
end
if length(Omega)<length(F(:))
    x0 = Omega(end)+1;
    y0 = length(F(:));
    meank = data(end);
    F(x0:y0) = meank;
end
%
F_out = F;
end