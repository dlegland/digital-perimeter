function createImages_rectangle_A80_B40(varargin)
%CREATEIMAGES_RECTANGLE_A40_B20  One-line description here, please.
%
%   output = createImages_rectangle_A80_B40(input)
%
%   Example
%   createImages_rectangle_A40_B20
%
%   See also
%
 
% ------
% Author: David Legland
% e-mail: david.legland@inrae.fr
% INRAE - BIA Research Unit - BIBS Platform (Nantes)
% Created: 2026-12-17,    using Matlab 26.2.0.3386108 (R2026b)
% Copyright 2026 INRAE.


%% Initializations

% ellipse size, and shape name
LW = [80 40];
shapeName = sprintf('Rectangle_A%02d_B%02d', LW(1), LW(2));

% size of digitized 2D images
dims = [100 100];

% number of simulations
nSimuls = 1000;

% allocate memory for result image (and parameter table)
params = zeros(nSimuls, 3);
stack = zeros([dims nSimuls], 'uint8');


%% Main iteration

% iterate over simulations
for iSimul = 1:nSimuls
    % generate shape with random position
    center = rand(1,2) + 50;
    theta = rand * 180;
    params(iSimul,:) = [center theta];

    % generate discrete image
    rect = [center LW theta];
    img = discreteRectangle(dims, rect) * 255;
    stack(:,:,iSimul) = img;
end


%% Post-processing

% save table of position + orientation
tabParams = Table(params, {'CenterX', 'CenterY', 'Theta'});
paramFileName = sprintf('params_%s.txt', shapeName);
write(tabParams, fullfile('params', paramFileName));

% save stack of 2D images
stackFileName = [shapeName '_stack.tif'];
savestack(stack, fullfile('images', stackFileName));
