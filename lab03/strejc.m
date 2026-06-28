function [MSE] = strejc(wej,y, k)
    T = wej(1);
    n = wej(2);
    
    load piecyk_3_cels.mat;

    l = [k];
    m = [1];
    for i = 1:n
        [l, m] = series(l, m, [1], [T 1]);
    end
    
    czas = 1:1:300;
    ym1 = step(l, m, czas);
    
    MSE = sum((y - ym1).^2);
    
    u = ones(size(y)); 
    y1exper = iddata(y, u, 1); 
    y1model = tf(l, m);
    
    compare(y1exper, y1model, 300);
    grid on;
end