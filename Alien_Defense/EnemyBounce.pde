class EnemyBounce extends Enemy //Child class of the class Enemy with also different movement and display functions/methods.
{
  private float enemyBounceSpeed;
  private Animation spinningAni;
  
  
  EnemyBounce(float eSpeed)
  {
    super(eSpeed, "bouncingE");//This takes the parameter that goes to the constructor from the parent class.
    enemyBounceSpeed = eSpeed + 0.3    ;
    
    PVector vel = getVelocity();
    vel.add(enemyBounceSpeed,enemyBounceSpeed);   
    
    PVector pos = getPosition();
    spinningAni = new Animation(pos.x,pos.y,20,5,"bouncingE", true, 50, 50);
  }
  
  void display() //Displays the object.
  { 
    
    PVector pos = getPosition();
    image(getSprite(), pos.x,pos.y, 35, 35);
    spinningAni.update();
  }
  
  void move() //Makes the object move.
  {  
    
    PVector pos = getPosition();
    PVector vel = getVelocity();
    
    //Reverse the velocity by mutliplying -1 when the enemy reaches the screen bounds.
    if (pos.x > width || pos.x < 0)
    {
      vel.x *= -1; 
    }
    if(pos.y > height || pos.y < 0)
    {
      vel.y *= -1;
    }
    
    vel.setMag(enemyBounceSpeed); //Sets the magnitude to the speed just in case anything did go wrong.   
    pos.add(vel); //Adds the velocity to the positional vector of the object.
    
    spinningAni.updateValues(pos.x, pos.y);
  }
  
}
