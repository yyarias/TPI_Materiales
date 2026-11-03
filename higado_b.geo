// -----------------------------------------------------------------------------
//  Modelo PMMA en hígado bovino
// -----------------------------------------------------------------------------

SetFactory("OpenCASCADE");

// Unidades [mm]
// -----------------------------------------------------------------------------
// Parámetros Geométricos
// -----------------------------------------------------------------------------
// Se modela el PMMA como un cilindro de base circular con radio R y altura H
R=12; // radio del cilindro
H = 10; // altura del cilindro

//y el hígado aprox como una caja, sin mucha más vuelta
l = 380; //largo del hígado
a = 300; //ancho del hígado
e = 140; //espesor del hígado
//acordate que te guardaste la refe en el bib del overleaf

// -----------------------------------------------------------------------------
// Las construcciones propiamente
// -----------------------------------------------------------------------------
// PMMA
Cylinder(10)={0,0,-H/2,0,0,H,R};
//el hígado hecho caja jajajaja
Box(20)={-a/2, -l/2, -e/2, a, l, e};
//y ahora posta, todo lo que es hígado sin pmma
BooleanDifference{ Volume{20}; Delete;}{Volume{10};}

// -----------------------------------------------------------------------------
// Los physical groups
// -----------------------------------------------------------------------------
Physical Volume("higado") = {20};
Physical Volume("pmma") = {10};
Physical Surface("tapa_u") = {2};
Physical Surface("tapa_l") = {3};
Physical Surface("lateral") = {1};
//ponerle malla 1 es aniquilar a la compu. Preguntar cómo refinar la malla si usé los comandos
//de volúmenes, no creé los puntos
