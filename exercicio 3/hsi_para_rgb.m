function img_rgb = hsi_para_rgb(H, S, I)
    R = zeros(size(I));
    G = zeros(size(I));
    B = zeros(size(I));

    mask = H >= 0 & H < 120;
    Hm = H(mask); Sm = S(mask); Im = I(mask);
    B(mask) = Im .* (1 - Sm);
    R(mask) = Im .* (1 + Sm .* cosd(Hm) ./ cosd(60 - Hm));
    G(mask) = 3*Im - (R(mask) + B(mask));

    mask = H >= 120 & H < 240;
    Hm = H(mask) - 120; Sm = S(mask); Im = I(mask);
    R(mask) = Im .* (1 - Sm);
    G(mask) = Im .* (1 + Sm .* cosd(Hm) ./ cosd(60 - Hm));
    B(mask) = 3*Im - (R(mask) + G(mask));

    mask = H >= 240 & H <= 360;
    Hm = H(mask) - 240; Sm = S(mask); Im = I(mask);
    G(mask) = Im .* (1 - Sm);
    B(mask) = Im .* (1 + Sm .* cosd(Hm) ./ cosd(60 - Hm));
    R(mask) = 3*Im - (G(mask) + B(mask));

    img_rgb = cat(3, R, G, B);
    img_rgb = max(0, min(1, img_rgb));
end
