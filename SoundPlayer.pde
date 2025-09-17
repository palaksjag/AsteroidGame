/* This source code is copyrighted materials owned by the UT system and cannot be placed 
into any public site or public GitHub repository. Placing this material, or any material 
derived from it, in a publically accessible site or repository is facilitating cheating 
and subjects the student to penalities as defined by the UT code of ethics. */

import processing.sound.*;

class SoundPlayer 
{
  SoundFile boomPlayer, popPlayer, gameOverPlayer;
  SoundFile explosionLargeAsteroid, explosionShip, explosionSmallAsteroid;
  SoundFile ohYea, missileLaunch;
  
  SoundPlayer(PApplet app, float globalVolume) 
  {
    boomPlayer = new SoundFile(app, "explode.mp3"); 
    boomPlayer.amp(globalVolume);
    
    gameOverPlayer = new SoundFile(app, "over.mp3"); 
    gameOverPlayer.amp(globalVolume);
    
    popPlayer = new SoundFile(app, "plop.mp3");
    popPlayer.amp(globalVolume);

    explosionLargeAsteroid = new SoundFile(app, "bigexplosion.mp3");
    explosionLargeAsteroid.amp(globalVolume);
    
    explosionSmallAsteroid = new SoundFile(app, "smallexplosion.mp3");
    explosionSmallAsteroid.amp(globalVolume);

    explosionShip = new SoundFile(app, "explosion.mp3");
    explosionShip.amp(globalVolume);

    ohYea = new SoundFile(app, "ohyea.mp3");
    ohYea.amp(globalVolume);

    missileLaunch = new SoundFile(app, "shoot.mp3");
    missileLaunch.amp(globalVolume);
  }

  void playExplosion() 
  {
    boomPlayer.play();
  }

  void playPop() 
  {
    popPlayer.play();
  }

  void playGameOver() 
  {
    gameOverPlayer.play();
  }
  
  void playExplosionLargeAsteroid() 
  {
    explosionLargeAsteroid.play();
  }

  void playExplosionSmallAsteroid() 
  {
    explosionSmallAsteroid.play();
  }
  
  void playExplosionShip() 
  {
    explosionShip.play();
  }

  void playOhYea() 
  {
    ohYea.play();
  }

  void playMissileLaunch() 
  {
    missileLaunch.play();
  }
}
