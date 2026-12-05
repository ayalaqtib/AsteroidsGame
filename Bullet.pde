
class Bullet extends Floater {

  public Bullet(Spaceship theShip) {

    // Copy the spaceship's position
    myCenterX = theShip.getMyCenterX();
    myCenterY = theShip.getMyCenterY();

    // Copy the spaceship's speed
    myXspeed = theShip.getMyXspeed();
    myYspeed = theShip.getMyYspeed();

    // Copy the spaceship's direction
    myPointDirection = theShip.getMyPointDirection();

    // Give the bullet a color
    myColor = color(255, 255, 0);

    // Give the bullet an initial push
    accelerate(6.0);
  }

  // Draw a triangle-ish bullet
  public void show() {

  fill(0, 255, 255);
  stroke(255);
  strokeWeight(1);

  // Top triangle
  triangle(
    (float)myCenterX, (float)myCenterY - 10,
    (float)myCenterX - 4, (float)myCenterY,
    (float)myCenterX + 4, (float)myCenterY
  );

  // Bottom triangle
  triangle(
    (float)myCenterX, (float)myCenterY + 10,
    (float)myCenterX - 4, (float)myCenterY,
    (float)myCenterX + 4, (float)myCenterY
  );

  // Left triangle
  triangle(
    (float)myCenterX - 10, (float)myCenterY,
    (float)myCenterX, (float)myCenterY - 4,
    (float)myCenterX, (float)myCenterY + 4
  );

  // Right triangle
  triangle(
    (float)myCenterX + 10, (float)myCenterY,
    (float)myCenterX, (float)myCenterY - 4,
    (float)myCenterX, (float)myCenterY + 4
  );
}
  
  public void move() {

  myCenterX += myXspeed;
  myCenterY += myYspeed;

}

}//end of bullet class

