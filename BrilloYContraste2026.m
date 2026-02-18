clear 
close all
clc

%Preparación de la imagen 
imagen = imread("kiss.jpg"); %Convertir la imagen en una variable
imshow(imagen);
size(imagen); %Obtnemos el alto, ancho y las capas

%Transformar la imagen
img = double(imagen); %Para crear una matriz de la imagen
[alto, ancho, capa] = size(img) %Arreglo
a = 0; %aAumulador

for x = 1 : alto
    for y = 1 : ancho
        a = img (x,y,capa) + a; %Recabar la información de cada pixel
    end
end

brillo = a / (alto*ancho)

b = 0;

for x = 1 : alto
    for y = 1 : ancho
        b = (brillo - img(x,y,capa))^2  + b; %Recabar la información de cada pixel
    end
end


contraste = sqrt(b / (alto*ancho-1))