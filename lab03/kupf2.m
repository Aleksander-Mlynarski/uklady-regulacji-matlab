function [MSE] = kupf2(wej, y, k)
    T1 = wej(1);
    T2 = wej(2);
    tau = wej(3);
    if T1 <= 0 || T2 <= 0 || tau <= 0
        MSE = 1e10;
        return;
    end
    
    load piecyk_3_cels.mat;
    
    [ld, md] = pade(tau, 10); 
    [l, m] = series(ld, md, [k], [T1*T2, T1+T2, 1]);
    
    czas = 1:1:300;
    ym1 = step(l, m, czas);
    
    MSE = sum((y - ym1).^2);
    
    u = ones(size(y)); 
    y1exper = iddata(y, u, 1); 
    y1model = tf(l, m);
    compare(y1exper, y1model, 300);
    grid on;
end