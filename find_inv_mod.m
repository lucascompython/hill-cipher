function inv = find_inv_mod(a, m)
    a = mod(a, m);
    for x = 1:m
        if mod(a * x, m) == 1
            inv = x;
            return;
        end
    end
    inv = -1;
end
