function I = HinhThang(f, a, b, N)

if N <= 0
    error('N phải > 0');
end

% Đảm bảo a < b
if a > b
    [a,b] = deal(b,a);
end

h = (b - a) / N;
x = linspace(a, b, N+1);
y = arrayfun(f, x);



I = h * (0.5*y(1) + sum(y(2:N)) + 0.5*y(N+1));
end
