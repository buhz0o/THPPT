function [c, n] = PPChiaDoi(fx, a, b, saiso)
    n = 0;
    c=0;
    while(1)
        n = n+1;
        c = (a+b)/2;
        if( fx(c)*fx(a) < 0 )
            b = c;
        elseif ( fx(c) * fx(a) > 0 )
            a = c;
        else 
            fprintf('Nghiem: %f', c);
        end
        e = abs(b-a); 
        if( e < saiso )
            break;
        end
    end
end