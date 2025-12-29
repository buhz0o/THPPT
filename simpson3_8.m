function I = simpson3_8(f, a, b, N)
% SIMPSON3_8 - Phương pháp Simpson 3/8
% f : hàm số f(x)
% a,b : cận tích phân
% N : số khoảng chia (N phải chia hết cho 3)

% Kiểm tra điều kiện N
if mod(N,3) ~= 0 || N <= 0
    error('Simpson 3/8 yêu cầu N chia hết cho 3 và > 0');
end
if a > b
    [a,b] = deal(b,a);
end
% KHÔNG đổi cận, KHÔNG lấy abs
h = (b - a) / N;

x = linspace(a, b, N+1);

% Đảm bảo tính đúng với vector
y = f(x);

% Chỉ số bội của 3 (trừ điểm đầu và cuối)
idx3 = 4:3:N;

I = 3*h/8 * ( ...
    y(1) + ...
    3*sum(y(2:N)) - ...
    3*sum(y(idx3)) + ...
    y(N+1) );
end
