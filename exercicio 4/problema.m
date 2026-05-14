% Problema 2.1 - Conversao para RGB de Cores Seguras (Web-Safe Colors)

clear; clc; close all;

% Descobre a pasta onde este script esta salvo e muda para ela
[script_dir, ~, ~] = fileparts(which('problema'));
if isempty(script_dir)
    script_dir = pwd;
end
cd(script_dir);
disp(['Diretorio de trabalho: ' script_dir]);

% =====================================================================
% PARTE B - Aplicar na imagem do cubo de cores
% =====================================================================

if ~exist('cubo_cores.png', 'file')
    error('Arquivo cubo_cores.png nao encontrado. Coloque-o na mesma pasta que problema.m');
end

img_original = imread('cubo_cores.png');
disp('Imagem carregada com sucesso.');

% =====================================================================
% PARTE A - Conversao para cores seguras (inlined)
% Niveis validos: {0, 51, 102, 153, 204, 255} -> round(x/51)*51
% =====================================================================
img_safe = uint8(min(round(double(img_original) / 51) * 51, 255));

% Exibir comparacao lado a lado
figure('Name', 'Problema 2.1 - Cores Seguras');
subplot(1,2,1);
imshow(img_original);
title('Imagem Original');

subplot(1,2,2);
imshow(img_safe);
title('RGB Cores Seguras');

% Mostrar diferenca (erro de quantizacao)
figure('Name', 'Diferenca de quantizacao');
diff_img = abs(double(img_original) - double(img_safe));
imshow(uint8(diff_img * 5));
title('Diferenca amplificada (x5) entre original e cores seguras');

% Salvar resultados
imwrite(img_safe, 'resultado_cores_seguras.png');
imwrite(uint8(diff_img*5), 'diferenca_quantizacao.png');

fprintf('Erro medio de quantizacao: %.2f niveis\n', mean(diff_img(:)));
disp('Imagens salvas.');
