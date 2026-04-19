function G_neq_out_matrix = circ_tnprod_restmat(G,C,n)
G = circshift(G,-n); % arrange G{n} to the last core, so we only need to multiply the first N-1 core
N = size(G,1);
G_n_out = G{1};
for i=1:N-2
   G_n_out = tensor_contra_padone(G_n_out,G{i+1},2*i+2,1,2*i+2,4);
end
%
vec = circshift(1:N,-n);
%
G_neq_out_tensor = tensor_contra_padone(G_n_out,C,3:2:2*N-1,vec(1:N-1),2*N,N);
%
Nway = size(G_neq_out_tensor);
rNway = [Nway,ones(1,N+2-ndims(G_neq_out_tensor))];
%
m = [N+1,N+2,1];   n = 2:N;
%
tempG = permute(G_neq_out_tensor,[m,n]);
G_neq_out_matrix = reshape(tempG,prod(rNway(m)),prod(rNway(n)));
end