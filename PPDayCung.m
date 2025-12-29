function [x,n] = PPDayCung(fx, a, b, ss)
n = 0; 
x = 0;
x0 = a;
while(1)
    n = n + 1;
    x = ((a*fx(b))-(b*fx(a)))/(fx(b)-fx(a));
    if (fx(x)*fx(a)<0)
        b = x;
    elseif (fx(x)*fx(a)>0)
            a = x;
    end
        epsilon = abs(x-x0);
        if (epsilon < ss)
            break;
        end
        x0=x;
end
end