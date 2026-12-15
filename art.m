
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
%% Razonamiento
% Basicamente coges la
% función randi y la utilizas dos veces para poder generar números del 1
% al 7 pues si solo la usas una vez sería imposible. Como eso te generará
% un valor máximo de 25 y tu solo puedes obtener hasta el 21 (se
% podría coger hasta el 14 pero se descartan más tiradas), 
% si sale 22,23,24,25 se repite la tirada. 
% Luego se hace mod(n,7) y se le suma 1 porque si no el 7, 14 y 21 nunca
% darían 7 sino 0.