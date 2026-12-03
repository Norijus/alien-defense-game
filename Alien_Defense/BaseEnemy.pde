class BaseEnemy extends Enemy {  //A child class of Enemy that has its own display and move functions/methods.
  
  
  private float speed;
  
 BaseEnemy(float eSpeed)
 {
   super(eSpeed, "EnemyShip");
   speed = eSpeed;
   
 }
  
  void display()
  {
    image(getSprite(), getPosition().x, getPosition().y, 35,35);
  }
  
  void move()
  {
    //Subtractes the target vector and the enemy position and then adds the velocity to move the enemy towards the target. 
    PVector targetVector = new PVector (500,400);
    PVector vel = PVector.sub(targetVector, getPosition()); //This removes the weird x-axis and y-axis clamping that happens when checking for x and y seperatly.
    vel.setMag(speed);
    getPosition().add(vel);
  }  
  
}
