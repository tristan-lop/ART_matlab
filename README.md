He planteado el problema de la siguiente manera:
1. Crear una lista para poder almacenar los datos para luego comprobar el rango de valores (stem) y la distribución de probabilidad (histogram).
2. Dado que la función randi(5) sólo devuelve números entre uno y 5, es necesario hacer alguna operación para poder llegar a tener números aleatorios del 1 al 7.
Por ello, mi primera idea fue sumar algún tipo de número entero, sacado con alguna otra función aleatoria y luego hacer alguna función estilo módulo. 
Sin embargo, después de pensarlo un poco, la primera parte de la idea no tenía mucho futuro pues habría números que no saldrían nunca. Por ejemplo, si se hiciera: 
```matlab
lista = zeros(1,100)
for i =1:length(lista)
num=randi(5);
lista(i)=mod(num+2,7);
end
``` 

Dado que al sumar 2 ya quito la posibilidad de que salga 1 o 2, al hacer módulo nunca llegaré a 7 por limitación de la operación.
La segunda parte de la función, es decir, la operación mod(x,7) sí era interesante, así que decidí usarla. Para solucionar el tema de no cubrir el rango de números que
necesitaba había que multiplicar o incrementar el tamaño de los números combinados, así que después de pensarlo bastante, decidí hacer esto:

```matlab
lista = zeros (1,100000); 
for i=1:length(lista)
    n=5*(randi(5)-1)+randi(5);
    lista (i) = mod(n,7)+1;
end
```
Como el problema era no generar números lo suficientemente amplios para aprovechar bien la función módulo, caí en que podía generar más combinaciones de números para
cubrir bien el rango. Por tanto, ahora n puede estar entre 1 y 25 (el -1 es para hacer que salga 1, de otra manera n_min = 1 + 1 = 2 y se descarta la posibilidad de tener un 1)
y al hacer el módulo, se generarán números del 1 al 6, que se soluciona bastante fácil sumando 1. 

Al comprobar la solución con el histograma, me di cuenta de que los valores entre 2 y 4 eran bastante más superiores al resto. Tras pensarlo, llegué a la conclusión de que se 
debía al hecho de que estaba generando números del 1 al 25 y que del 22 al 25 no entraban en bloques de división de 7. Si generara números del 1 al 21, generaría 3 bloques de 7 y no quedarían sueltos.
Por ello, implementé las siguientes líneas que si bien no son las más elegantes realizan su función correctamente:
```matlab
lista = zeros (1,100000); 
for i=1:length(lista)
    n=5*(randi(5)-1)+randi(5);
while n > 21 
    n=5*(randi(5)-1)+randi(5);
end
lista (i) = mod(n,7)+1;
end

%stem(lista,'r') % del 1 al 7
 histogram(lista) %comprobacion equiprobables
title('ART con 100000 muestras')
```
Que básicamente es repetir la obtención de n si te sale un número mayor de 21. También se podría hacer con 14 y descartar más tiradas, pero consideré más eficiente esto.

Viendo los histogramas para distintas longitudes de lista (100,1000,10000,100000) se ve que, efectivamente, al aumentar el número de iteraciones se consigue una buena distribución uniforme.

