clear; clc; close all;

[script_dir, ~, ~] = fileparts(which('problema'));
if isempty(script_dir)
    script_dir = pwd;
end
cd(script_dir);

if ~exist('washington.png', 'file')
    error('Arquivo washington.png nao encontrado. Salve a imagem nesta pasta.');
end

img = imread('washington.png');
if size(img, 3) == 3
    img_gray = rgb2gray(img);
else
    img_gray = img;
end

figure('Name', 'Histograma');
imhist(img_gray);
title('Histograma da imagem');
xlabel('Nivel de cinza'); ylabel('Frequencia');

intervalo_rio = [0, 45];
cor_amarelo   = [255, 255, 0];

img_resultado = pseudo_colorir(img_gray, intervalo_rio, cor_amarelo);

figure('Name', 'Problema 2.2 - Rio Amarelo');
subplot(1,2,1); imshow(img_gray);    title('Original (cinza)');
subplot(1,2,2); imshow(img_resultado); title(sprintf('Rio amarelo [%d-%d]', intervalo_rio(1), intervalo_rio(2)));

imwrite(img_resultado, 'resultado_rio_amarelo.png');
fprintf('Intervalo utilizado: [%d, %d]\n', intervalo_rio(1), intervalo_rio(2));
disp('Imagem salva.');
