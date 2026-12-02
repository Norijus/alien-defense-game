class Player{ //Class Player which will be the user. 
 
private float positionPlayerX = 500; 
private float positionPlayerY = 400;
float playerWidth = 100, playerHeight = 100;
private int playerHealth = 5000;
private Animation playerAni;


 Player() 
 {
   playerAni =  new Animation(positionPlayerX,positionPlayerY,93,12,"Earth", true, 100,100);
 }
 void display() 
 {
   playerAni.updateValues(positionPlayerX, positionPlayerY);
   playerAni.update();
 }
 
private void updateHealth(int eDamage)
{ 
  
    playerHealth -= eDamage; //Takes away 45 from the players health depending on the damage of the enemy. 
    
    if (playerHealth < 0)
    {
     playerHealth = 0;
    }   
}


boolean collisionWithEnemy(Enemy e) //Distance between player and enemy collision detection.
{
  return dist(e.ePosition.x, e.ePosition.y, positionPlayerX, positionPlayerY) < 70 ;
}

int getHealth()
{
  return playerHealth;
}
 
 void reset()
 {
   playerHealth = 450;
 }
 
 void powerUpClick()
 {
   playerHealth = 450;
 }
 
private void healthBarDisplay()
 {
  rectMode(CORNER);
  rect(75,100,playerHealth,50);
 }
 
 }
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
