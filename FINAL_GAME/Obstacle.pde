class Obstacle{
// variables
int x;
int y;
int w;
int h;

int left;
int right;
int top;
int bottom;

color c = color(100,250,79);

//constructor
//These need to become randomized but have to always have atleast 
//the players width available on screen
//Also should add end walls to make it look more like a street.
Obstacle(){
  x= int(random(50,width-w/2 ));
   y= 0;
  w = 250;
  h = 35; 
  
  left = x - w/2;
  right = x + w/2;
  top = y - h/2;
  bottom = y + h/2;
  
}
  
 
  void render(){
    rectMode(CENTER);
    fill(c);
    image(bloackerImg,x,y,w,h);
  }
  
  void move(){
      y = y + 4;
  left = x - w/2;
  right = x + w/2;
  top = y - h/2;
  bottom = y + h/2;
  }
  void playerCollide(Player aPlayer){
   // colliding from left
    if(aPlayer.top <= bottom &&
      aPlayer.bottom >= top &&
      aPlayer.right > left &&
      aPlayer.left <= left){
        aPlayer.isMovingRight = false;
        aPlayer.x = left - aPlayer.w/2;
        println("OH NO");
      }
      
      // coliding from the right
    if(aPlayer.top<= bottom &&
      aPlayer.bottom >= top &&
      aPlayer.left < right &&
      aPlayer.right >= right){
        aPlayer.isMovingLeft = false;
        aPlayer.x = right + aPlayer.w/2;
        println("OH NO");
      }
      // colide from the top
   if(aPlayer.left <= right &&
     aPlayer.right >= left &&
     aPlayer.bottom > top &&
     aPlayer.top <= top){
       aPlayer.isMovingDown = false;
       aPlayer.y = top - aPlayer.h/2;
       println("OH NO");
     }
     
     // collide from bottom
     if(aPlayer.left <= right &&
       aPlayer.right >= left &&
       aPlayer.top < bottom &&
       aPlayer.bottom >= bottom){
         aPlayer.isMovingUp = false;
         aPlayer.y = bottom + aPlayer.h/2;
         println("OH NO");
       }
  }
}
