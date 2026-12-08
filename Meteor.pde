class Meteor {
  PVector pos;
  PVector vel;
  PVector acc;
  float radius;

  Meteor() {
    // Start at random X position at the top of the screen
    pos = new PVector(random(20, width - 20), -20);
    // Initial downward velocity
    vel = new PVector(0, random(2, 5));
    // Gravity acceleration
    acc = new PVector(0, 0.05);
    radius = random(10, 25);
  }

  void update() {
    vel.add(acc);
    pos.add(vel);
  }

  void display() {
    fill(150); // Grey meteors
    noStroke();
    ellipse(pos.x, pos.y, radius * 2, radius * 2);
  }
}
