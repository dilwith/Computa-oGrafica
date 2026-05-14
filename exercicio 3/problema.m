clear; clc; close all;

img = zeros(500, 500, 3);
img(1:250,   1:250,   2) = 1;
img(1:250,   251:500, 1) = 1;
img(251:500, 1:250,   3) = 1;
img(251:500, 251:500, 2) = 1;

[H, S, I] = rgb_para_hsi(img(:,:,1), img(:,:,2), img(:,:,3));

kernel = ones(25, 25) / 625;

H_norm      = H / 360;
H_filtrado  = conv2(H_norm, kernel, 'same') * 360;
img_filtroH = hsi_para_rgb(H_filtrado, S, I);

S_filtrada  = conv2(S, kernel, 'same');
img_filtroS = hsi_para_rgb(H, S_filtrada, I);

figure('Name', 'Problema 1.3 - Filtro de Media nas Componentes HSI');
subplot(1,3,1); imshow(img);         title('Original');
subplot(1,3,2); imshow(img_filtroH); title('(a) Filtro 25x25 em H');
subplot(1,3,3); imshow(img_filtroS); title('(b) Filtro 25x25 em S');

imwrite(img,         'imagem_original.png');
imwrite(img_filtroH, 'resultado_filtroH.png');
imwrite(img_filtroS, 'resultado_filtroS.png');

disp('Concluido. 3 imagens salvas.');
