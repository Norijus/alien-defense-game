class EndScreen { //The EndScreen class makes sure when the game ends a end screen will show up showing score and some text.
  
  int scoreForGame = 0;
  
  void display()
  { 
    background(20);

    textAlign(CENTER);
    textSize(50);
    fill(255, 0, 0);
    text("YOU DIED!", width/2, height/2 - 50);

    textSize(25);
    fill(255);
    text("Click to restart.", width/2, height/2 + 20);
    
    textSize(25);
    fill(255);
    text("Score: " + scoreForGame, width/2, height/2 + 50);
 
    textAlign(CORNER);
  }    
  
  boolean clickedRestart()
  {
    return true;
  }
  
  
  void setScore(int score)
  {
    scoreForGame = score;
  }
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
}
