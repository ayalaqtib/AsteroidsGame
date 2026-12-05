//your variable declarations here
Spaceship myShip;
Star [] stars;
ArrayList<Asteroid> asteroids;
ArrayList<Bullet> bullets;

public void setup() 
{
  //your code here
  size(800,600);
  myShip = new Spaceship();
  
  stars = new Star[200];
  for (int i = 0; i < stars.length; i++){
    stars[i] = new Star();
  }
  
  asteroids = new ArrayList<Asteroid>();
  bullets = new ArrayList<Bullet>();
  
  //creating 10 asteroids
  for(int i = 0; i < 10; i++){
    asteroids.add(new Asteroid());
  }
}




public void draw() 
{
  background(0);

  //stars
  for(int i = 0; i < stars.length; i++){
    stars[i].show();
  }

  //asteroids
  for(int i = asteroids.size()-1; i >= 0; i-- ){
    Asteroid a = asteroids.get(i);

    float distance = dist(
      (float)myShip.myCenterX,
      (float)myShip.myCenterY,
      (float)a.getMyCenterX(),
      (float)a.getMyCenterY()
    );

    if(distance < 20) {
      asteroids.remove(i);
    }
    else {
      a.show();
      a.move();
    }
  }

  //bullets
  for(int i = bullets.size()-1; i >= 0; i--) {
  
    bullets.get(i).show();
    bullets.get(i).move();
  
    //remove bullets when they leave the screen
    if(bullets.get(i).myCenterX < 0 ||
       bullets.get(i).myCenterX > width ||
       bullets.get(i).myCenterY < 0 ||
       bullets.get(i).myCenterY > height) {
  
      bullets.remove(i);
    }
  }

//check for bullet and asteroid collisions
  for(int i = bullets.size()-1; i >= 0; i--) {
  
    for(int j = asteroids.size()-1; j >= 0; j--) {
  
      Bullet b = bullets.get(i);
      Asteroid a = asteroids.get(j);
  
      float distance = dist(
        (float)b.myCenterX,
        (float)b.myCenterY,
        (float)a.getMyCenterX(),
        (float)a.getMyCenterY()
      );
  
      if(distance < 25) {
        asteroids.remove(j);
        bullets.remove(i);
        break;
      }
    }
  }
  
  //spawn new asteroids when there are none left
  if(asteroids.size() == 0) {
    for(int i = 0; i < 10; i++) {
      asteroids.add(new Asteroid());
    }
  }

  myShip.show();
  myShip.move();

}//end of draw








public void keyPressed() {

  if (keyCode == LEFT) {
    myShip.turn(-10);
  }

  if(keyCode == RIGHT) {
    myShip.turn(10);
  }

  if(keyCode == UP) {
    myShip.accelerate(0.5);
  }

  if(keyCode == DOWN) {
    myShip.accelerate(-0.5);
  }

  //teleport using T
  if(key == 't' || key == 'T'){
    myShip.myXspeed = 0;
    myShip.myYspeed = 0;

    myShip.myCenterX = Math.random() * width;
    myShip.myCenterY = Math.random() * height;

    myShip.myPointDirection = Math.random() * 360;
  }

  //shoot bullets using spacebar
  if(key == ' ') {
    bullets.add(new Bullet(myShip));
  }

}//end of keypressed
