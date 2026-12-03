abstract class Enemy //Abstract class Enemy this class is like a blueprint to other classes that inherit this class. 
{                    //It has all the framework of the class apart from methods/functions that each child class will be different such as movement and display.
  
  //Variables for the class.
  private float radius = 25;
  private PVector ePosition = new PVector();
  private PVector vel = new PVector();
  private PImage enemyShip;
  private int damage = 50;
  
  
  Enemy(float eSpeed, String enemyImg) //Class constructor which takes the speed for the enemy. This speed increase by ever 5 rounds.
  {
    vel.add(eSpeed,eSpeed); //Sets the speed to the velocity vector.
    
   int xAxisRange = 0;
   int yAxisRange = 0;
   
   
   if (random(1) < 0.5)
   {
     xAxisRange = (int)random(50, 350);     
   }
   else
   {
     xAxisRange = (int) random(651, 950);
   }
   
   if (random(1) < 0.5)
   {
     yAxisRange = (int)random(50, 300);     
   }
   else
   {
     yAxisRange = (int) random(601, 750);
   }
   
        ePosition.x = xAxisRange; //Sets the position of the enemy in a vector variable.
        ePosition.y = yAxisRange; //Sets the position of the enemy in a vector variable.
        
        enemyShip = loadImage(enemyImg + "1" + ".png");
  }
  
  abstract void move(); //These methods/functions are not provided by the abstract class due to the child classes having different movement.
  abstract void display(); //This makes the child class have their own movement code and display code.

  protected int getDamage()   //All getters with protected means that only the child classes can use these getters not the main program.
  {
    return damage;
  }
  
 protected PVector getPosition()
  {
    return ePosition;
  }
  
 protected PImage getSprite()
  {
    return enemyShip;
  }
  
  protected PVector getVelocity()
  {
    return vel;
  }
}
