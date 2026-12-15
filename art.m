
lista = zeros(1,10000); 
for i=1:length(lista)
    n=5*(randi(5)-1)+randi(5);
    while n > 21 
    n=5*(randi(5)-1)+randi(5);
    end
    lista (i) = mod(n,7)+1;
end
 %stem(lista,'r') % del 1 al 7
 histogram(lista) %comprobacion equiprobables
title('ART')
