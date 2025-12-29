function [tien, lui] = daohamOh(f, h, x0)
% DAO HAM SO O(h)
% f  : function_handle
% h  : buoc
% x0 : diem tinh dao ham

    % Xấp xỉ tiến
    tien = (f(x0 + h) - f(x0)) / h;

    % Xấp xỉ lùi
    lui  = (f(x0) - f(x0 - h)) / h;
end
