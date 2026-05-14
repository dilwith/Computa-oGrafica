function img_safe = rgb_para_cores_seguras(img)
    img_double = double(img);
    img_safe   = uint8(round(img_double / 51) * 51);
    img_safe   = min(img_safe, uint8(255));
end
