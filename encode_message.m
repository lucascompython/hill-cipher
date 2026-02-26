function encoded = encode_message(msg, A)
    alphabet = 'ZABCDEFGHIJKLMNOPQRSTUVWXY';

    msg_nums = arrayfun(@(c) find(alphabet == c) - 1, msg)';

    if mod(length(msg_nums), 2) == 1
        msg_nums = [msg_nums; 0]; % pad with 'Z'
    end

    encoded_nums = [];
    for i = 1:2:length(msg_nums)
        block = msg_nums(i:i+1);
        encoded_nums = [encoded_nums; mod(A * block, 26)];
    end

    encoded = alphabet(encoded_nums + 1);
end
