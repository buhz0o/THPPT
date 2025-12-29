function I = Simpson(f, a, b, N)
% SIMPSON - Phương pháp Simpson 1/3
% f : hàm số f(x)
% a,b : cận tích phân
% N : số khoảng chia (N phải chẵn)

% Kiểm tra N
if mod(N,2) ~= 0 || N <= 0
    error('Simpson 1/3 yêu cầu N là số chẵn và > 0');
end
if a > b
    [a,b] = deal(b,a);
end
% KHÔNG đổi cận, KHÔNG lấy trị tuyệt đối
h = (b - a) / N;

x = linspace(a, b, N+1);

% Đảm bảo hàm xử lý vector đúng
y = f(x);

I = h/3 * ( ...
    y(1) + ...
    4*sum(y(2:2:N)) + ...
    2*sum(y(3:2:N-1)) + ...
    y(N+1) );
end
