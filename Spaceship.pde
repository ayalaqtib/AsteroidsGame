class Spaceship extends Floater  
{   
    //your code here
    public Spaceship() {
    
    corners = 4;

    xCorners = new int[corners];
    yCorners = new int[corners];

    xCorners[0] = -8;
    yCorners[0] = -8;

    xCorners[1] = 16;
    yCorners[1] = 0;

    xCorners[2] = -8;
    yCorners[2] = 8;

    xCorners[3] = -2;
    yCorners[3] = 0;

    myColor = color(255, 157, 226);

    myCenterX = width / 2;
    myCenterY = height / 2;

    myXspeed = 0;
    myYspeed = 0;

    myPointDirection = 0;
    }
    
    
    //getter methods for Bullet class
    public double getMyCenterX() {
      return myCenterX;
    }
    
    public double getMyCenterY() {
      return myCenterY;
    }
    
    public double getMyXspeed() {
      return myXspeed;
    }
    
    public double getMyYspeed() {
      return myYspeed;
    }
    
    public double getMyPointDirection() {
      return myPointDirection;
    }



}//end of Spaceship class
















