class Menu {  //A class that deals with the menu of the game when starting.
 private int buttonPosX = 250;
 private int buttonPosY = 400;
 private int buttonWidth = 250;
 private int buttonHeight = 80;
 private int buttonCorneredEdgeVal = 25;
 private boolean mouseInside = false;
 private color buttonColour = color(175);
 private boolean menuActive = false;
 private String score;
 private boolean highlightreferenceButton;
 private color referenceButtonColour = color(175);
 private boolean referenceActive = false;
  
  
  
  Menu() 
  {
    menuActive = true; //Sets boolean to true. This is to make sure the menu should be displayed on screen.
  }
  
  void display() //Method to display the menu.
  {
    if (!referenceActive)
    {
    //Creates the button and text for the menu.
    highlightButton(isMouseInside()); //Checks if the button should be highlighted.
    buttonCreate(); //Creates the button for the main menu.
    buttonText(); //Text for the main button.
    createTitle(); //Creates the title of the game.
    createScoreText(); //Creates the text for the score   
    createReferenceButton();
    }
    else
    {
      createRefPage();
      checkToGoBack();
    }
  }
  
 private boolean isMouseInside() //Checks if the mouse are in the bounds of the button. Then return a boolean if TRUE - mouse is inside OR FALSE - mouse is not inside.
  {
    if ((mouseX >= 125 && mouseY >= 360) && (mouseX <= 375 && mouseY <= 440)) //Bound check.
    {
      mouseInside = true; //Returns value.
    }
   else if ((mouseX >= 125 && mouseY >= 510) && (mouseX <= 375 && mouseY <= 590))
    {
      mouseInside = true;
      highlightreferenceButton = true;
    }
    else
    {
      highlightreferenceButton = false;
      mouseInside = false; //Returns value.
    }
    
    return mouseInside; 
  }
  
 private void highlightButton(boolean colorType) //Highlights the button.
{
      if (colorType == true && highlightreferenceButton != true) //Checks what color it should be. TRUE - Highlighted color OR FALSE - Base color.
    {
      buttonColour = color(200); //Highlighted color.
    }
    else
    {
      buttonColour = color(175); //Base color.
    }
    if (colorType == true && highlightreferenceButton == true)
    {
      referenceButtonColour = color(200);
    }
    else
    {
      referenceButtonColour = color(175);
    }
}
    
  private void buttonText() 
    {
      fill(0, 0,255);
      text("Start", 200,415);      
      textSize(50);
    }
    
  private void buttonCreate() 
    {
      rectMode(CENTER);
      fill(buttonColour);
      rect(buttonPosX,buttonPosY,buttonWidth, buttonHeight, buttonCorneredEdgeVal); //The button is made by a rectangle drawn on the screen.
      
    }
    boolean buttonClicked() //Checks if the mouse button was clicked.
     {      
      boolean startButtonInside = (mouseX >= 125 && mouseY >= 360 && mouseX <= 375 && mouseY <= 440);
      boolean refButtonInside  = (mouseX >= 125 && mouseY >= 510 && mouseX <= 375 && mouseY <= 590);
       
       if (startButtonInside && mouseButton == LEFT)
       {
         menuActive = false;
         return true;
       }
       
       if (refButtonInside && mouseButton == LEFT)
       {
         referenceActive = true;
         return false;     
       }
       
       return false;
     }
    
    boolean menuState() //Its a getter method. This only returns a variable from the class when called. This ensures encapsulation  is achieved.
      {
       return menuActive; //Returns the menu state to make sure it switches to the game state.
      }
    
    boolean referenceState()
    {
      return referenceActive;
    }
    
   private void createTitle() 
    {
      fill(0, 0,255);
      text("Alien Defense", 100,100);
    }
    
   private void createScoreText() //Creates the score text and reads OR writes to a file.
    {    
      String path = sketchPath("score.csv"); //This saves a string which is the path for the file called "score.csv".
      File scoreFile = new File(path); //This makes a variable which is a file. This allows me to check if the file exisits with the exisits() function for files.       
      
      if (scoreFile.exists() == true) //Checks if the file exisits. //<>// //<>//
      {                   
          try (BufferedReader read = createReader("score.csv");) //This opens a read-only reader to read a file and this is in a try & catch which tries the code and catches an error code. This allows the game to still run.
          {
            score = read.readLine(); //This reads the first line in "score.csv" and saves it into a variable score.
            read.close(); //This closes the reader to make sure it doesnt read any other information.
          }
          catch (IOException e) //Catches the error which happens when the file exisits but has no data to read from. As the code above reads the first line. This exception is an IO exception.
          {
              score = "ERROR READING FILE"; //Score text gets changed to error reading file.           
          }
          
      }
      else //If the file doesnt exisit.
      {
       PrintWriter input = createWriter("score.csv"); //Creates a printwriter which edits the file to add/delete data etc.
       input.println("0"); //Since the file didnt exist the score will be changed to 0.
       score = "0"; //Sets the score to 0 too.
       input.flush(); //The flush function will make sure all the data is written to the file.
       input.close(); //Closes the file so no other data will be written into it.
      }
      
      text("Score: " + score, 150,650);   //Displays the score to the main menu.
    }
    
 private void createReferenceButton()
   {
      rectMode(CENTER);
      fill(referenceButtonColour);
      rect(250,550,250, 80, 25); 
      
      fill(0, 0,255);
      text("Reference", 150,565);      
      textSize(50);
   }
    
 private void createRefPage()
    {
      fill(0, 0,255);
      textSize(40);
      text("Credits (Press E to go back)", 15,100);
      noFill();
      
      fill(255);
      textSize(15);
      text("mieki256 (2022) UFO spritesheet 0 [online image].\nAvailable at: \nhttps://opengameart.org/content/ufo-spritesheet-0\n(Accessed: Decemeber 4th)\nLicence: CC0. OpenGameArt.org.", 15, 150);
      text("j_hyde (2024) Rotating Pixel Art Earth. [2D sprite sheet].\n Available at: \nhttps://opengameart.org/content/rotating-pixel-art-earth\n(Accessed: 4th December 2025). \nLicence: CC-BY 3.0. OpenGameArt.org", 15, 250);
      text("BizmasterStudios (2016) Explosives and Medic Stuff\n(From PixelTime).[2D sprite sheet]. \nAvailable at: \nhttps://opengameart.org/content/\nexplosives-and-medic-stuff-from-pixeltime\n(Accessed: 4th December 2025). \nLicence: CC-BY 3.0. OpenGameArt.org", 15, 350);
      text("NiceGraphic (2018) Simple Explosion.[2D sprite]. \nAvailable at: https://opengameart.org/content/\nsimple-explosion\n(Accessed: 4th December 2025).\nLicence: CC0.OpenGameArt.org", 15, 480);
      text("awesomeduck (2018) Assorted Space Ships 16x16 and 32x32. \n[2D sprite sheet]. \nAvailable at: https://opengameart.org/content/\nassorted-space-ships-16x16-and-32x32\n(Accessed: 5th December 2025). Licence: CC0.OpenGameArt.org", 15 ,575);
    }
    
   private void checkToGoBack()
    {
      if (keyPressed)
      {
        if(key == 'e' || key == 'E' )
        {
          referenceActive = false;
          background(255);
        }
        
      }
      
    }
}
