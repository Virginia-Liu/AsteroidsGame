public class Bullet extends Floater {
  public Bullet(Spaceship theShip){
   myCenterX = theShip.getX();
   myCenterY = theShip.getY();
   myXspeed = theShip.getspeedX();
   myYspeed = theShip.getspeedY();
   myPointDirection = theShip.getPointDirection();
   accelerate(6.0);
  }  
  public void show(){
    ellipse((float)myCenterX, (float)myCenterY,5,5);
  }
  public double getX() { return myCenterX; }
  public double getY() { return myCenterY;}
}
