void setup() {
  size(800, 600);
}

void draw() {
  background(200, 220, 255);

  // suelo
  rect(0, height*0.75, width, height*0.25);

  dibujarCasa(width*0.3, height*0.5);
  dibujarSol(width*0.8, height*0.2);
}

void dibujarCasa(float x, float y) {

  float ancho = width * 0.2;
  float alto = height * 0.2;

  // cuerpo
  rect(x, y, ancho, alto);

  // techo
  triangle(x, y, x + ancho, y, x + ancho/2, y - alto/2);

  // puerta
  rect(x + ancho*0.4, y + alto*0.5, ancho*0.2, alto*0.5);
}

void dibujarSol(float x, float y) {

  float tamaño = width * 0.2;

  circle(x, y, tamaño);

  // rayos
  line(x - tamaño, y, x + tamaño, y);
  line(x, y - tamaño, x, y + tamaño);
}
