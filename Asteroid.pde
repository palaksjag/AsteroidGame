/* This source code is copyrighted materials owned by the UT system and cannot be placed 
into any public site or public GitHub repository. Placing this material, or any material 
derived from it, in a publically accessible site or repository is facilitating cheating 
and subjects the student to penalities as defined by the UT code of ethics. */

class BigAsteroid extends GameObject
{
  float rotInc = .1;
  int health = 0;
  
  BigAsteroid(PApplet applet, int xpos, int ypos, int frame, float rotInc, float speed, float direction, int health) 
  {    
    super(applet, "asteroids.png", 3, 1, 51);

    this.rotInc = rotInc;
    setXY(xpos, ypos);
    setVelXY(0, 0);
    setScale(.5);
    setFrame(frame);
    setSpeed(speed, direction);
    setHealth(health);

    // Domain keeps the moving sprite withing specific screen area 
    setDomain(0, 0, applet.width, applet.height, Sprite.REBOUND );
  }

  void update() 
  {
    setRot(getRot() + rotInc);
  }
  
  int getHealth(){
    super.getHealth();
    return this.health;
  }
  
  void setHealth(int newHealth){
    this.health = newHealth;
  }

  void decreaseHealth()
  {
    this.health -= 1;
  }
  
  void setInactive()
  {
    super.setInactive();
    soundPlayer.playExplosionLargeAsteroid();
  }
  
  void drawOnScreen() {
    String msg;
    fill(255);
    textSize(20);
    float xpos = (float)getX() + 20;
    float ypos = (float)getY() - 40;
    msg = Integer.toString(health);
    text(msg, xpos, ypos);
    drawBar(color(255, 0, 0), xpos, ypos, health);
  }
}


/*****************************************/


class SmallAsteroid extends GameObject
{
  float rotInc = .1;
  float accel = 30;
  int health = 0;
  
  SmallAsteroid(PApplet applet, int xpos, int ypos, int frame, float rotInc, float speed, float direction, int health) 
  {
    super(applet, "smallAsteroids.png", 3, 1, 51);

    this.rotInc = rotInc;
    
    setXY(xpos, ypos);
    setVelXY(0, 0);
    setScale(.5);
    setFrame(frame);
    setSpeed(speed, direction);
    setHealth(health);

    // Domain keeps the moving sprite withing specific screen area 
    setDomain(0, 0, applet.width, applet.height, Sprite.REBOUND );
  }

  void update() 
  {
    setRot(getRot() + rotInc);
  }
  
  int getHealth(){
    return health;
  }
  
  void setHealth(int newHealth){
    this.health = newHealth;
  }

  void decreaseHealth()
  {
    this.health -= 1;
  }
  
  void setInactive()
  {
    super.setInactive();
    soundPlayer.playExplosionSmallAsteroid();
  }

  void drawOnScreen() {
    String msg;
    fill(255);
    textSize(20);
    float xpos = (float)getX() + 20;
    float ypos = (float)getY() - 40;
    msg = Integer.toString(health);
    text(msg, xpos, ypos);
    drawBar(color(255, 0, 0), xpos, ypos, health);
  }
}
