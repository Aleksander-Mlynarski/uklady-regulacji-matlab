function wyn = funkcje_kosztu(wej)
ISE = 0;
IAE = 0;
wyn = 0;

%l = [5]; 
%m = [1, 5, 2, 1];
l = [1]; 
m = [2, 1, 1, 0];
Tf = 100;
t = 0:0.1:Tf;

T = 0.01; 
kp = wej(1);
ki = wej(2);
kd = wej(3);

lr = [kd+kp*T, ki*T+kp, ki]; 
mr = [T, 1, 0];

[lo, mo] = series(lr, mr, l, m);

lz = lo;
mz = lo+mo;

y = step(lz, mz, t);
err = 1-y;

IAE = sum(abs(err.*t'));
ISE = sum((err.*t').^2);

wyn = ISE;
end