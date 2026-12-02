Player player;
Menu menu;
EndScreen gameOverScreen;
boolean gameScreen = false; //TRUE = GameScreen FALSE = MenuScreen
ArrayList<Enemy> enemyList = new ArrayList<Enemy>();
ArrayList<PowerUps> powerUpList = new ArrayList<PowerUps>();
ArrayList<Animation> animationList = new ArrayList<Animation>();
int waveNum = 1;
int gameRounds = 1;
int score = 0;
int playerHealth = 100;
boolean endScreen = false;
boolean backgroundMake = false;
float scoreMultipler = 1;
float enemySpeed = 0.5;
boolean shouldSpawnPowerUp = false;
boolean referencePage = false;
boolean firstWaveStillGoing = true;

 void setup () //Start of game it will run the code once.
 {
   size(1000,800);
   setBackground(300);
   windowResize(500,800);
   frameRate(60); //Changes the framerate. This it make sure the frame rate doesnt make any player or enemy movement bug out with very high frame rate.
   imageMode(CENTER);
   
   //Instantiate all my classes.
   menu = new Menu();
   player = new Player();
   gameOverScreen = new EndScreen();
 }
void draw() //Used as a update function and a draw function to make objects on the screen appear.
{
  displayBackground();
  
  if (endScreen)
  {
    gameOverScreen.setScore(score);
    gameOverScreen.display();
    return;    
  }
  
  if (!gameScreen) //Checks what state the game is in. This state checks if the menu should display.
  {
    menu.display();  
    return;
  }   
     windowResize(1000,800);
     runGame(); //This runs the game if the previous condition was not met.
}
void mousePressed() //An event capture that checks if the mouse is pressed.
{
   if (endScreen)
   {
     resetValues();
     return;
   }
  if (!gameScreen && !endScreen)
  {
    if (menu.buttonClicked())
    {
      gameScreen = true;
      cursor(CROSS);
      
      if (firstWaveStillGoing)
      {
        spawnStartingEnemies();
        firstWaveStillGoing = false;
      }
    }
    
    return;
  }
  
  if (gameScreen)
  {
    enemyMouseCheck();
    enemyCollision();
  }
  
}

void runGame() //This is the game logic method.
{  
  player.display(); //Displays the player on screen.
  displayAllE(); //Displays all the enemies on screen.
  enemyCollision(); //Checks if the enemy has collided with player object
  moveEnemy(); //Moves the enemy.
  drawAnimation();
}

void fillEnemyArrayList() //Fills the Arraylist with enemies. 
{
  for (int i = 0; i < waveNum; i++) //Checks how many enemies should be spawned in on the current wave.
  {
    if (gameRounds < 5) //If the gameRounds is less than 5.
    {
    enemyList.add(new BaseEnemy(enemySpeed)); //Adds normal enemies than move towards the player.
    }
    else
    {
      float randNum = random(0,4); //Random number between 0-4.
      if(int(randNum) == 0) //20% chance for a bounce Enemy to spawn.
      {
        enemyList.add(new EnemyBounce(enemySpeed)); //Adds a new type of enemy to the enemy list..
      }
      else 
      {
        enemyList.add(new BaseEnemy(enemySpeed)); //Spawns a normal enemy 80% chance.       
      }     
    }
    
    if (shouldSpawnPowerUp && powerUpList.isEmpty() && gameRounds > 1)
    {
      shouldSpawnPowerUp = false;
      powerUpList.add(new PowerUps());
    }
    
  } //<>//
}

void enemyMouseCheck() //Checks if the mouse clicks on the enemy.
{
  for (int i = enemyList.size() - 1; i>= 0; i--) 
    {
      Enemy e = enemyList.get(i); //Sets the list index to the class enemy.
      
      if (dist(mouseX,mouseY,e.ePosition.x,e.ePosition.y) < e.radius) //Checks the distance between the mouse and enemy object and if the number is smaller than the enemies radius it means its within the enemys object.
      {
        animationTrigger(e.ePosition.x,e.ePosition.y,3,12,"Explosion", false, 50,50);
        enemyList.remove(i); //Removes the enemy from the list.
        //print("Location:" + e.positionX + e.positionY);
        float temp = score + (2 * scoreMultipler); //stores a temp value to calculate the score.
        score = int(round(temp)); //Rounds the temp val since it has a float score multipler to has no decimals.
        break; //Breaks out of the loop.
      }
      
    }
    
    for (int i = powerUpList.size() - 1; i>= 0; i--)
    {
      PowerUps power = powerUpList.get(i);
      if (dist(mouseX,mouseY,power.xpos,power.ypos) < 45)
      {
        powerUpList.remove(i);
        player.powerUpClick();
      }
    }
}

void displayGameGUI() //Displays all the GUI of the game.
{
  fill(0,0,255);
  text("Score:" + score,80 ,80, 0);
  textSize(20);
  fill(255,255,255, 0);
  rectMode(CORNER);
  stroke(255);
  rect(74,99,451,51);
  noStroke();
  fill(0,255,0);
  text("Round: " + gameRounds, 850,50);
  textSize(50);
  player.healthBarDisplay();
}

void enemyCollision() //The collision check for the enemy.
{
  
  for (int i = enemyList.size() - 1; i>= 0; i--) 
    {
      Enemy e = enemyList.get(i); //Sets the list index to the class enemy.
        
      if (player.collisionWithEnemy(e) == true) //Checks the distance between the player and enemy object and if the number is smaller than the players radius it means its within the enemys object.
        {   
            player.updateHealth(e.damage);
            animationTrigger(e.ePosition.x,e.ePosition.y,3,12, "Explosion",false,50,50);
            enemyList.remove(i); //Removes the enemy from the list.
            background(255); //Resets the background.                          
            break;         
        }
    } 
    
    if (player.getHealth() <= 0) //If the player health is lower or equal to 0.
    {
     endScreen = true;
     gameScreen = false;
    }
}

void moveEnemy() 
{
  for (int i = enemyList.size() - 1; i>= 0; i--) 
    {
      Enemy e = enemyList.get(i); //Sets the list index to the class enemy.
      e.move(); //Calls the class function to move the object.
    }
      refresh(); //Refreshes the screen.
  
}

void displayAllE() //This displays all the enemies.
{
  if (enemyList.size() >= 1) //If the list of enemies has more than 1 enemy.
  {
    for (Enemy e : enemyList) //Iterates through all the enemies.
    {
      
      e.display(); //Calls the class function to display.
 
    }
  }
  else 
  {
    incrementVariables();
    fillEnemyArrayList();
  }
  
  for (PowerUps p : powerUpList)
  {
    if (gameScreen == true)
    {
      p.display();
    }
  }
}
void resetValues() //Resets the values for the game when the player dies.
{
  //Objects
   player.reset();
   resetE();
   
   //States
   gameScreen = false;
   endScreen = false; 
   firstWaveStillGoing = true;
   cursor(NORMAL);
   
   //Numbers
   updateScoreIfHigher();
   score = 0;
   gameRounds = 0;
   waveNum = 0;
   scoreMultipler = 1;
   enemySpeed = 2;   
   
   //reset Screen
   windowResize(500,800);
   background(255);
}

void setBackground(int starNum) //This makes the cool star background.
{
      loadPixels(); //Load pixels function allows for the array of pixels to be edited.
      for (int i = 0; i < pixels.length; i++) //This iterates through all the array.
      {
        pixels[i] = color(0); //Makes the pixels black.
      }
      
      for (int i = 0; i < starNum; i++) //Iterates depending on how many stars you want.
      {
        int randX = int(random(width)); //Makes a random X cord depending on the screens width.
        int randY = int(random(height)); //Makes a random Y cord depending  on the screens height.
        
        int index = randX + randY * width; //Since an array is 1D and the cords are 2D. You need to add both x and y and times by the width to find the correct index for the array.
        
        pixels[index] = color(255);    //Sets the index and color of the white pixels.
      } //<>//
}

void displayBackground() 
{
  updatePixels(); //Since updatePixels only displays the pixels for one frame i have to keep calling the update function to keep drawing the background.
} //<>//
  
  void refresh() //Refreshes the screen.
  {
    background(255); //Clears background.
    displayBackground(); //Displays background.
    player.display(); //Displays the player.
    displayGameGUI(); //Displays the game GUI.
    displayAllE(); //Displays the enemies.
    
    //This order is important since it goes top(Bottom layer) and bottom(Top layer). Changing the order many display objects under others.
    
  }

void updateScoreIfHigher() //Checks if the score from the game was higher than the score saved in the file ("score.csv").
{
      String path = sketchPath("score.csv"); //Makes a path to the file.
      File scoreFile = new File(path); //Makes a variable file.       
      if (scoreFile.exists() == true) //Checks if the file exisits.
      {          
          String temp = null; //Sets the temp val to null since it has no data and cant be undefined.
          try (BufferedReader read = createReader("score.csv");) //Try and catch to make sure no errors while reading the file happens.
          {
            temp = read.readLine(); //Stores the score from the csv file to the temp value.
            read.close(); //Closes the reader.
          }
          catch (IOException e) //If an IO Exception happens then output an error message.
          {
             print("ERROR ON UPDATING SCORE!");         
          }
          
          if (score > int(temp)) //Checks if the current score is bigger than the score saved in file.
          {
            PrintWriter input = createWriter("score.csv"); //Creates a printwriter to write data to.
             input.println(score); //Prints the score to the csv first line.             
             input.flush(); //Makes sure the data gets written properly into the file.
             input.close(); //Closes the writer to not input any other data to the file.
          }
      }
      
}

void incrementVariables()
{
  gameRounds++; //Game round increments by 1.
  waveNum++; //Wave of how many enemies increases by 1.
  shouldSpawnPowerUp = true; 
  
  if (gameRounds % 5 == 0) //Checks if the gameRounds has any remainders after divided by 5.
  {
    scoreMultipler = scoreMultipler + random(0.5,1); //Increases the score multipler.
    enemySpeed = enemySpeed + 0.1; //Increases the speed of the enemies.
  }
  
}

void animationTrigger(float x, float y, int totalFrames, int aniDelay, String type ,Boolean looping, int W, int H)
{
  animationList.add(new Animation(x,y,totalFrames,aniDelay,type, looping, W, H)); //Adds an animation object to the list so the ArrayList can interate through all the 
}                                                                                 //animations on-screen.

void drawAnimation() //Animations plays depending on what is in the AnimationList.
{
  for (int i = animationList.size() -1; i >= 0; i-- )
  {
    if (animationList.get(i).update())
    {
      animationList.remove(i);
    }
  }
}

void resetE()
{
  enemyList.clear();
  powerUpList.clear();
  animationList.clear();
  shouldSpawnPowerUp = false;
}

void spawnStartingEnemies()
{
  enemyList.clear();
  for (int i = 0; i< waveNum; i++)
  {
    enemyList.add(new BaseEnemy(enemySpeed));
  }
}
