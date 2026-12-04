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
max_grid=0.5;
min_grid=0.1;
Mesh.CharacteristicLengthMax = 30;

//y el hígado aprox como una caja, sin mucha más vuelta
l = 150; //largo del hígado
a = 150; //ancho del hígado
e = 150; //espesor del hígado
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
//esto es un intento de refinar la malla sobre la superficie del pmma, a ver cómo sale:
Field[1] = Distance; //campo escalar, distancia
Field[1].SurfacesList = {1,2,3}; //acá le digo distancia a quién (se queda con el mínimo)
Field[1].Sampling = 20; //esto particiona las curvas fronteras en 20 puntos, con eso arma puntos sobre la superficie a los cuales va a medir la distancia

Field[2] = Threshold;//esto hace que pueda usar de input el output de otro field
Field[2].InField = 1; //acá le digo input del field 1
Field[2].SizeMin = 2; //malla mínima
Field[2].SizeMax = 30; //malla máxima
Field[2].DistMin = 1.0; //esto es a partir de qué distancia puede empezar a modificar el valor de malla mínimo
Field[2].DistMax = 20.0; //y a qué distancia tiene que llegar ya con el valor de malla máximo

Background Field = 2; //esto es para que malle con lo del campo 2

//estas tres de abajo son para "resetear" los parámetros que automáticamente asigna gmsh y que salga todo del campo 2
Mesh.MeshSizeExtendFromBoundary = 0;
Mesh.MeshSizeFromPoints = 0;
Mesh.MeshSizeFromCurvature = 0;
