function [MSE] = kupf1(wej,y, k)
    T = wej(1);
    tau = wej(2);
    
    load piecyk_3_cels.mat;
    
    [ld, md] = pade(tau, 10); 
    [l, m] = series([k], [T 1], ld, md);
    
    czas = 1:1:300;
    ym1 = step(l, m, czas);
    
    MSE = sum((y - ym1).^2);
    
    u = ones(size(y)); 
    y1exper = iddata(y, u, 1); 
    y1model = tf(l, m);
    
    compare(y1exper, y1model, 300);
    grid on;
end