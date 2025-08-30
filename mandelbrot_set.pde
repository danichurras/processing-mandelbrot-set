float scale = -0.5;

void setup() {
  size(360, 360);
  pixelDensity(1);
  loadPixels();

  for (int i = 0; i < width; i++) {
    for (int j = 0; j < height; j++) {

      float a = map(i, 0, width, -2.5, 2.5);
      float b = map(j, 0, height, -2.5, 2.5);


      float ca = a;
      float cb = b;
      
      int n = 0;
      int z = 0;

      while (n < 100) {
        float aa = a*a - b*b;
        float bb = 2 * a * b;
        
        a = aa + ca;
        b = bb + cb;
        
        if (abs(a+b) > 16) {
          break;
        }
        n++;
      }
      
      float bright = map(n, 0, 100, 0, 255);
      if (n == 100)
        bright = 0;

      int pix = i + j * width;
      pixels[pix] = color(bright, bright, bright, 255);
    }
  }



  updatePixels();
}


void draw() {
  //
}
