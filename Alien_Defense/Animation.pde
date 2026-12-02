class Animation  //A class that is for animations this is to move game logic and animation logic apart in my MAIN code.
{
 
  private float posX;
  private float posY;
  private int totalFrames;
  private int frameIndex = 0;
  private PImage[] animationFrames;
  private int delayFrame;
  private int delayCounter = 0;
  String animationType;
  private Boolean aniLoop;
  private int aniWidth;
  private int aniHeight;
  
  Animation(float X, float Y, int frames, int delay, String typeAni, Boolean Loop, int W, int H)
  {
    posX = X;
    posY = Y;
    totalFrames = frames;
    delayFrame = delay;
    animationType = typeAni;
    aniLoop = Loop;
    aniWidth = W;
    aniHeight = H;
    animationFrames = new PImage[totalFrames];
    
    for (int i = 0; i < totalFrames; i++)
    {
      animationFrames[i] = loadImage(typeAni + i + ".png");
    }
  }
  
 boolean update()
  {
    
    image(animationFrames[frameIndex], posX, posY, aniWidth, aniHeight);
    
    delayCounter++;
    if (delayCounter >= delayFrame)
    {
      frameIndex++;
      delayCounter = 0;
    }
    
   if (aniLoop)
   {
     if (frameIndex >= totalFrames)
     {
       reset();
     }
     return false;
   }else
   {
     return frameIndex >= totalFrames;
   }    
  }
  
 private void reset()
  {
    frameIndex = 0;
    delayCounter = 0;   
  }
  
  void updateValues(float x, float y)
  {
    posX = x;
    posY = y;    
  }
  
  
 
  
}
