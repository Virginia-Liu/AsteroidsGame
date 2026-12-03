Spaceship bob = new Spaceship();
Asteroid rocks = new Asteroid();
ArrayList<Bullet> shots = new ArrayList<Bullet>();
ArrayList<Asteroid> asteroids = new ArrayList<Asteroid>();
Star[] stars = new Star[100];
 public void setup() 
{
  size(500,500);
  background(0);
  for(int i = 0; i <100; i++) {
    stars[i] = new Star ();}
  for(int a = 0; a<2; a++){
    asteroids.add(new Asteroid());

  }
}
public void draw() 
{
  background(0);
  for(int i = 0; i<100;i++){
    stars[i].show();}
  bob.move();
  bob.show();
  
  for(int i = asteroids.size()-1; i>=0; i--){
  Asteroid a = asteroids.get(i);
  float d = dist((float)bob.getX(), (float)bob.getY(), (float)asteroids.get(i).getX(), (float)asteroids.get(i).getY());
  if(d<10){
    asteroids.remove(i);
  }
  else{
   asteroids.get(i).move();
   asteroids.get(i).show();
  }
  for (int c = 0; c< shots.size(); c++){
    shots.get(c).move();
    shots.get(c).show();
     float s = dist((float)Bullet.getX(), (float)Bullet.getY(), (float)shots.get(c).getspeedX(), (float)shots.get(c).getspeedY());
  if(s<10){
    Bullet.remove(c);
}
}
}
}
public void keyPressed()
{
  if(key == 'a' || keyCode ==LEFT )
    bob.turn(-5);
  if(key == 'd' || keyCode ==RIGHT )
    bob.turn(5);
  if(key == 'w' || keyCode ==UP )
    bob.accelerate(0.5);
  if(key == 's' || keyCode ==DOWN )
    bob.accelerate(-0.5);
  if(key== ENTER)
    bob.hyperspace();
  if (key == ' ')
     shots.add(new Bullet(bob));
}
