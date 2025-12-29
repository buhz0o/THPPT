function [tien, lui, tt] = daohamOh2(f, h, x0)
% DAO HAM SO O(h^2)
% f  : function_handle
% h  : buoc
% x0 : diem tinh dao ham

    % Xấp xỉ tiến O(h^2)
    tien = (-3*f(x0) + 4*f(x0 + h) - f(x0 + 2*h)) / (2*h);

    % Xấp xỉ lùi O(h^2)
    lui  = (3*f(x0) - 4*f(x0 - h) + f(x0 - 2*h)) / (2*h);

    % Xấp xỉ trung tâm O(h^2)
    tt   = (f(x0 + h) - f(x0 - h)) / (2*h);
end
