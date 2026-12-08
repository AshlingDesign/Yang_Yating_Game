class Ship {
  PVector pos;
  float speed;
  float radius;

  Ship(float x, float y) {
    pos = new PVector(x, y);
    speed = 6;
    radius = 20;
  }

  void update() {
    if (keyPressed) {
      if (keyCode == LEFT && pos.x > radius) {
        pos.x -= speed;
      }
      if (keyCode == RIGHT && pos.x < width - radius) {
        pos.x += speed;
      }
    }
  }

  void display() {
    
    fill(255, 150, 0); 
    noStroke();
    float flameSize = random(15, 25); 
    triangle(pos.x - 8, pos.y + radius * 0.6, 
             pos.x + 8, pos.y + radius * 0.6, 
             pos.x, pos.y + radius * 0.6 + flameSize);

    
    fill(100, 150, 255); 
    
    triangle(pos.x - radius * 0.5, pos.y + 5, 
             pos.x - radius * 1.5, pos.y + radius * 0.8, 
             pos.x - radius * 0.3, pos.y + radius * 0.8);
    
    triangle(pos.x + radius * 0.5, pos.y + 5, 
             pos.x + radius * 1.5, pos.y + radius * 0.8, 
             pos.x + radius * 0.3, pos.y + radius * 0.8);

    
    fill(220, 220, 255); 
    triangle(pos.x, pos.y - radius * 1.2, 
             pos.x - radius * 0.6, pos.y + radius * 0.6, 
             pos.x + radius * 0.6, pos.y + radius * 0.6); 

    
    fill(0, 255, 255); 
    ellipse(pos.x, pos.y - 5, radius * 0.5, radius * 0.8);
   } 
}
