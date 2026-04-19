function G_neq_out_matrix=order_tnprod_restmat(G)
N = size(G,1);
G_n_out = G{1};
for i=1:N-2
   G_n_out = tensor_contra_padone(G_n_out,G{i+1},2*i+2,1,2*i+2,4);
end
%
G_neq_out_tensor = tensor_contra_padone(G_n_out,G{N},[1,2*N],[4,1],2*N,4);
%
Nway = size(G_neq_out_tensor);
rNway = [Nway,ones(1,2*N-ndims(G_neq_out_tensor))];
%
m = zeros(N,1); n = zeros(N,1);
for k=1:N
    m(k)=2*k;       n(k)=2*k-1;
end
tempG = permute(G_neq_out_tensor,[m,n]);
G_neq_out_matrix = reshape(tempG,prod(rNway(m)),prod(rNway(n)));
%
end