function img_rgb = pseudo_colorir(img_gray, intervalos, cores)
    img_rgb = repmat(img_gray, [1, 1, 3]);
    for k = 1:size(intervalos, 1)
        v_min = intervalos(k, 1);
        v_max = intervalos(k, 2);
        mask  = img_gray >= v_min & img_gray <= v_max;
        for c = 1:3
            canal          = img_rgb(:,:,c);
            canal(mask)    = cores(k, c);
            img_rgb(:,:,c) = canal;
        end
    end
end
