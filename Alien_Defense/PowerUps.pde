class PowerUps  //A class for powerUps only one type currently which is a medkit which heals the player fully.
{
  
  
  private String tag = "base";
  private float xpos;
  private float ypos;
  private PImage medkit;
  
  PowerUps()
  {
    xpos = random(100,900);
    ypos = random(100,700);
    medkit = loadImage("medkit002.png");
  }
  
  void display()
  {
    
   create();
    
  }
  
 private void create()
  {
    image(medkit,xpos,ypos,45,45);
  }
 
 String getTag()
 {
   return tag;
 }
 
}
