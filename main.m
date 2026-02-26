A = [5 4; 2 3];
msg = "AZUL";

cipher = encode_message(msg, A);


A = [3 7; 5 6];
cipher = "AHUJTFMUIY";


decoded = decode_message(cipher, A);

disp("Encoded: "), disp(cipher);
disp("Decoded: "), disp(decoded);
