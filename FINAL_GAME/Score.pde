class Score{
  
  
  int pScore;
  
  // score positions
int scoreX;
int scoreY;

// winning score
int winScore;
  
  Score(){
    pScore = 0;
    scoreX = width/8;
    scoreY = height/8;
     winScore = 6;
     
  }
  
  void render(){
       text(pScore, scoreX, scoreY);
     }
}
