function [H, S, I] = rgb_para_hsi(R, G, B)
    I = (R + G + B) / 3;

    soma    = R + G + B;
    min_val = min(min(R, G), B);

    S = zeros(size(I));
    mask = soma > 0;
    S(mask) = 1 - 3 .* min_val(mask) ./ soma(mask);

    num   = 0.5 * ((R - G) + (R - B));
    den   = sqrt((R - G).^2 + (R - B).*(G - B));
    den(den == 0) = eps;
    theta = acosd(num ./ den);

    H = zeros(size(I));
    H(B <= G) = theta(B <= G);
    H(B > G)  = 360 - theta(B > G);
    H(S == 0) = 0;
end
