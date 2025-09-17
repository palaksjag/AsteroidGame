import sprites.*;
import sprites.utils.*;
import sprites.maths.*;
import java.util.*;
import java.util.concurrent.*;
import gifAnimation.Gif;

GameLevel currentGameLevel; 
PImage background;
Gif gifBackground;
SoundFile bgMusic; // Sound file for background music

KeyboardController kbController;
SoundPlayer soundPlayer;
StopWatch stopWatch = new StopWatch();
int totalLives = 3;
int remainingLives;
float globalVolume = .2;

boolean startButtonRegistered = false;

int score = 0; // Track the score
int asteroidsDestroyed = 0; // Track number of asteroids destroyed

void setup() 
{
  size(1000, 700);

  // Load background music and set to loop
  bgMusic = new SoundFile(this, "starwarsBackground.mp3");
  bgMusic.loop();  // Start playing and looping background music
  bgMusic.amp(0.1); 
  
  // Load the animated GIF background
  gifBackground = new Gif(this, "gifBackground.gif");
  gifBackground.resize(1000, 700);
  gifBackground.loop(); // Loop the GIF continuously

  kbController = new KeyboardController();
  soundPlayer = new SoundPlayer(this, globalVolume);  

  currentGameLevel = new StartLevel(this);
  currentGameLevel.start();

  // Register the function (pre) that will be called by Processing before draw()
  registerMethod("pre", this);
}

// Executed before each next frame is drawn
void pre() 
{
  currentGameLevel.update();
  S4P.updateSprites(stopWatch.getElapsedTime()); 
  nextLevelStateMachine();
}

// Determine if the current GameLevel is finished and which new GameLevel is next
void nextLevelStateMachine()
{
  GameState state = currentGameLevel.getGameState();

  if (currentGameLevel instanceof StartLevel) {
    if (state == GameState.Finished) {
      currentGameLevel.stop(); // Stop the current GameLevel
      currentGameLevel = new AsteroidsLevel1(this); // Set the next GameLevel
      currentGameLevel.start(); // Start the new GameLevel
    }
  } else if (currentGameLevel instanceof AsteroidsLevel1) {
    if (state == GameState.Finished) {
      currentGameLevel.stop();
      currentGameLevel = new AsteroidsLevel2(this);
      currentGameLevel.start();
    } else if (state == GameState.Lost) {
      currentGameLevel.stop();
      currentGameLevel = new LoseLevel(this);
      currentGameLevel.start();
    }
  } 
  else if (currentGameLevel instanceof AsteroidsLevel2) {
    if (state == GameState.Finished) {
      currentGameLevel.stop();
      currentGameLevel = new AsteroidsLevel3(this);
      currentGameLevel.start();
    } else if (state == GameState.Lost) {
      currentGameLevel.stop();
      currentGameLevel = new LoseLevel(this);
      currentGameLevel.start();
    }
  } 
  else if (currentGameLevel instanceof AsteroidsLevel3) {
    if (state == GameState.Finished) {
      currentGameLevel.stop();
      currentGameLevel = new WinLevel(this);
      currentGameLevel.start();
    } else if (state == GameState.Lost) {
      currentGameLevel.stop();
      currentGameLevel = new LoseLevel(this);
      currentGameLevel.start();
    }
  }
  else if (currentGameLevel instanceof WinLevel) {
    if (state == GameState.Finished) {
      currentGameLevel.stop();
      currentGameLevel = new StartLevel(this);
      currentGameLevel.start();
    }
  } else if (currentGameLevel instanceof LoseLevel) {
    if (state == GameState.Finished) {
      currentGameLevel.stop();
      currentGameLevel = new StartLevel(this);
      currentGameLevel.start();
    }
  }
}

// Activated by Processing when a key is pressed
void keyPressed() 
{
  currentGameLevel.keyPressed();
  kbController.keyPressed(keyCode, key);
}

void keyReleased() 
{
  kbController.keyReleased(keyCode, key);
}

// Activated by Processing when the mouse button is pressed in the canvas
void mousePressed()
{
  currentGameLevel.mousePressed();
}

void draw() 
{
  background(0); // Set background to default black

  // Display looping GIF as background
  image(gifBackground, 0, 0, width, height);

  currentGameLevel.drawBackground();
  S4P.drawSprites();
  currentGameLevel.drawOnScreen();
  
  displayGameStats(); // Display game stats on screen
}

void displayGameStats() {
  fill(255);
  textSize(20);

  // Set right alignment and position these texts on the right side of the screen
  textAlign(RIGHT);
  text("Score: " + score, width - 20, 30); // Display the score on the right
  text("Asteroids Destroyed: " + asteroidsDestroyed, width - 20, 60); // Display asteroids destroyed on the right

  // Reset alignment back to LEFT in case other text uses it later
  textAlign(LEFT);
}
