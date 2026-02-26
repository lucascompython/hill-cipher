function decoded = decode_message(encoded, A)
    alphabet = 'ZABCDEFGHIJKLMNOPQRSTUVWXY';

    enc_nums = arrayfun(@(c) find(alphabet == c) - 1, encoded)';

    detA = mod(round(det(A)), 26);
    inv_detA = find_inv_mod(detA, 26);

    if inv_detA == -1
        error("Determinant of the matrix is not invertible mod 26.");
    end

    adjA = [ A(2,2)  -A(1,2);
            -A(2,1)   A(1,1) ];

    A_inv = mod(inv_detA * adjA, 26);

    decoded_nums = [];
    for i = 1:2:length(enc_nums)
        block = enc_nums(i:i+1);
        decoded_nums = [decoded_nums; mod(A_inv * block, 26)];
    end

    decoded = alphabet(decoded_nums + 1);
end
