function img = discreteReuleauxTriangle(varargin)
%DISCRETEREULEAUXTRIANGLE  Create binary image of a Reuleaux triangle
%
%   IMG = discreteReuleauxTriangle(LX, LY, SHAPE)
%   SHAPE has format: [XC YX R THETA]
%
%   Example
%     shape = [50 50 30 0];
%     img = discreteReuleauxTriangle(1:100, 1:100, shape);
%
%   See also
%   imShapes, discreteDisk, discreteEllipse, discreteLune
%
 
% ------
% Author: David Legland
% e-mail: david.legland@inrae.fr
% INRAE - BIA Research Unit - BIBS Platform (Nantes)
% Created: 2026-12-17,    using Matlab 26.2.0.3386108 (R2026b)
% Copyright 2026 INRAE.


% compute coordinate of image pixels
[lx, ly, varargin] = parseGridArgs(varargin{:});
[x, y]   = meshgrid(lx, ly);

% extract egg parameters
shape = varargin{1};
xc = shape(1);
yc = shape(2);
R  = shape(3);
th = shape(4);

% the height of the triangle
h  = R * sqrt(3) / 2;

% transform grid to have egg "centered" and pointing to the right
rot = createRotation(-deg2rad(th));
center = [xc yc];
tra = createTranslation(-center);
tra2 = createTranslation([0 h*2/3]);
[x, y] = transformPoint(x, y, tra2 * rot * tra);

% init image with black square
img = false(size(x));

% points above the basis of the triangle and below the top
ind  = find(y >= 0 & y <= h);
dist = (abs(x(ind))+R/2).^2 + (y(ind)-h).^2;
img(ind) = dist < R^2;

% points below the basis of the triangle
ind  = find(y > h);
dist = x(ind).^2 + y(ind).^2;
img(ind) = dist < R^2;


function [lx, ly, varargin] = parseGridArgs(varargin)
%PARSEGRIDARGS  Extract or compute position vectors for meshgrid
%
%   [LX LY] = parseGridArgs(LX, LY)
%   simply returns LX and LY.
%
%   [LX LY] = parseGridArgs([NX NY])
%   assumes LX = 1:NX and LY = 1:NY
%
%   [LX LY] = parseGridArgs([NX NY])
%   assumes LX = 1:NX and LY = 1:NY
%
%
%   Example
%   [lx ly] = parseGridArgs([100 100]);
%   [lx ly] = parseGridArgs(1:2:50, 1:4:100);
%   [lx ly varargin] = parseGridArgs(varargin{:});
%   for usage within another function.
%
%   See also
%     parseGridArgs3d

% ------
% Author: David Legland
% e-mail: david.legland@inra.fr
% Created: 2009-05-29,    using Matlab 7.7.0.471 (R2008b)
% Copyright 2009 INRA - Cepia Software Platform.


% If empty arguments, return default values
if isempty(varargin)
    lx = 1:100;
    ly = 1:100;
    return
end

var = varargin{1};

% case of a 2x3 matrix with starting position, increment, end position for
% each coordinate
if all(size(var) > [1 2])
    lx = var(1,1):var(1,2):var(1,3);
    ly = var(2,1):var(2,2):var(2,3);
    varargin(1) = [];
    return;
end

% first argument contains maximal position for each coordinate
if all(size(var) == [1 2])
    lx = 1:var(1);
    ly = 1:var(2);
    varargin(1) = [];
    return;
end

% first and second arguments contain vector for each coordinate
% respectively
if length(varargin) > 1
    lx = varargin{1};
    ly = varargin{2};
    varargin(1:2) = [];
    return
end

% otherwise, throws error
error('Error in parsing grid arguments');
