%==========================================================================
% Compute the tensor contraction of two tensors
% Input:
%   X - the first tensor
%   Y - the second tensor
%   n - The modes of X used to conduct contraction 
%   m - The modes of Y used to conduct contraction 
%  Output:
%   Out - the contraction result
function Out = tensor_contra_padone(X,Y,nx,ny,rNx,rNy)
Lx = size(X);      Ly = size(Y);   
Nx = ndims(X);     Ny = ndims(Y);
%
if nargin < 5, rNx=Nx; rNy=Ny; end
rLx = [Lx,ones(1,rNx-Nx)]; rLy = [Ly,ones(1,rNy-Ny)];
%
indexx = 1:rNx;     indexy = 1:rNy;
indexx(nx) = [];    indexy(ny) = [];
%
tempX = permute(X,[indexx,nx]);  tempXX=reshape(tempX,prod(rLx(indexx)),prod(rLx(nx)));
tempY = permute(Y,[ny,indexy]);  tempYY=reshape(tempY,prod(rLy(ny)),prod(rLy(indexy)));
tempOut = tempXX*tempYY;
Out     = reshape(tempOut,[rLx(indexx),rLy(indexy)]);
end