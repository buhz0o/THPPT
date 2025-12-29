function [x1, n] = PPTiepTuyen(fx, a, b, saiso)
    x1 = 0;
    n = 0;
    fd1 = diff(fx);
    fd2 = diff(fx, 2); 
    fxi = matlabFunction(fx, 'Vars', sym('x')); 
    fd1i = matlabFunction(fd1, 'Vars', sym('x'));
    fd2i = matlabFunction(fd2, 'Vars', sym('x'));
    x0 = a;
    while (1)
        if( fxi(x0)*fd2i(x0) > 0)
            break;
        else 
            tmp = x0;
            x0 = (tmp + b)/2;
        end
        if abs(x0 - b) < 1e-9; x0 = b; break; end 
    end
    
    while(1)
        n = n+1;
        x1 = x0 - fxi(x0)/fd1i(x0);
        if abs(x1 - x0) < saiso
            break;
        end
        x0 = x1;
    end
end