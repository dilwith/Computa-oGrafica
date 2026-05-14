clear; clc; close all;

if exist('barras_coloridas.png', 'file')
    img = im2double(imread('barras_coloridas.png'));
else
    disp('Imagem nao encontrada. Gerando barras coloridas sinteticas.');
    cores = [0 0 0; 1 0 0; 1 1 0; 0 1 0; 0 1 1; 0 0 1; 1 0 1; 1 1 1];
    altura = 300; larg = 80;
    img = zeros(altura, size(cores,1)*larg, 3);
    for k = 1:size(cores,1)
        for c = 1:3
            img(:, (k-1)*larg+1 : k*larg, c) = cores(k,c);
        end
    end
end

R = img(:,:,1);
G = img(:,:,2);
B = img(:,:,3);

[H, S, I] = rgb_para_hsi(R, G, B);

figure('Name', 'Problema 1.2 - RGB vs HSI em Monitor Monocromatico');
subplot(2,3,1); imshow(R);       title('R (Vermelho)');
subplot(2,3,2); imshow(G);       title('G (Verde)');
subplot(2,3,3); imshow(B);       title('B (Azul)');
subplot(2,3,4); imshow(H / 360); title('H (Matiz)');
subplot(2,3,5); imshow(S);       title('S (Saturacao)');
subplot(2,3,6); imshow(I);       title('I (Intensidade)');

imwrite(R,     'componente_R.png');
imwrite(G,     'componente_G.png');
imwrite(B,     'componente_B.png');
imwrite(H/360, 'componente_H.png');
imwrite(S,     'componente_S.png');
imwrite(I,     'componente_I.png');

disp('Concluido. 6 imagens salvas.');
