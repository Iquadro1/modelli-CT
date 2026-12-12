function x_tsvd = my_tsvd(U, S, V, b, tau)
% Estraiamo i valori singolari
sigma = diag(S);
% Prendiamo solo i primi tau vettori/valori
U_tau = U(:, 1:tau);
sigma_tau = sigma(1:tau);
V_tau = V(:, 1:tau);

% Applichiamo la formula: sommatoria di (u_i^T b / sigma_i) * v_i
% In forma matriciale: V_tau * (diag(1./sigma_tau) * (U_tau' * b))
coeffs = (U_tau' * b) ./ sigma_tau;
x_tsvd = V_tau * coeffs;
end