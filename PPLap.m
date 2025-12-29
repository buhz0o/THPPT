function [Nghiem,n]=PPLap(fx,fp,a,b,saiso)
    n=0;
    if(fx((a+b)/2)*fx(a) < 0)
        x0 = a;
    else
        x0 = b;
    end
    while(1)
        n = n + 1;
        Nghiem= fp(x0);
        e= abs(Nghiem-x0);
        if(e < saiso)
            break;
        end
    x0 = Nghiem;
    end
end