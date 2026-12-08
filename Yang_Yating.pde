// Global Variables
int gameState = 0; // 0 = Playing, 1 = Win, 2 = Lose
int startTime;
int surviveTime = 30000; // 30 seconds
Ship myShip;
ArrayList<Meteor> meteors;
int spawnRate = 25; 

void setup() {
  size(600, 800);
  resetGame();
}

void draw() {
  background(0); 
  
  if (gameState == 0) {
    // PLAYING
    myShip.update();
    myShip.display();
    
    if (frameCount % spawnRate == 0) {
      meteors.add(new Meteor());
    }
    
    for (int i = meteors.size() - 1; i >= 0; i--) {
      Meteor m = meteors.get(i);
      m.update();
      m.display();
      
      float d = dist(myShip.pos.x, myShip.pos.y, m.pos.x, m.pos.y);
      if (d < myShip.radius + m.radius) {
        gameState = 2; 
      }
      
      if (m.pos.y > height + m.radius) {
        meteors.remove(i);
      }
    }
    
    if (millis() - startTime > surviveTime) {
      gameState = 1; 
    }
    
    // Timer Bar
    fill(0, 255, 255);
    noStroke();
    float barWidth = map(millis() - startTime, 0, surviveTime, 0, width);
    rect(0, 0, constrain(barWidth, 0, width), 10); 
    
  } else if (gameState == 1) {
    // WIN STATE (Only 1 text() use here)
    background(0, 150, 0); 
    fill(255);
    textSize(40);
    textAlign(CENTER, CENTER);
    text("YOU WIN! Press 'R' to restart", width/2, height/2); // Text USE #1
    
  } else if (gameState == 2) {
    // LOSE STATE (Only 1 text() use here)
    background(150, 0, 0); 
    fill(255);
    textSize(40);
    textAlign(CENTER, CENTER);
    text("GAME OVER! Press 'R' to restart", width/2, height/2); // Text USE #2
  }
}

void keyPressed() {
  if (gameState != 0 && (key == 'r' || key == 'R')) {
    resetGame();
  }
}

void resetGame() {
  gameState = 0;
  startTime = millis();
  myShip = new Ship(width/2, height - 50);
  meteors = new ArrayList<Meteor>();
}
