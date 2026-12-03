class Player {
 //variables
 int x; 
 int y;
 
 int w;
 int h;
 
 boolean isMovingLeft;
 boolean isMovingRight;
  boolean isMovingUp;
 boolean isMovingDown;
 
 int speed;
 // for collision with object
 int left;
  int right;
  int top;
  int bottom;
 
color c;
 
 boolean shouldRemove;
 //constructor
 Player(int startingX, int startingY, int startingW, int startingH){
  x = startingX;
  y = startingY;
  w = startingW;
  h = startingH;
  
  isMovingLeft = false;
  isMovingRight = false;
  isMovingUp = false;
  isMovingDown = false;
  
  speed = 10;
  //collision with object
  left = x - w/2;
  right = x + w/2;
  top = y - h/2;
  bottom = y + h/2;
  
  
  shouldRemove = false;
 }
 
 //functions
 void render(){
  rectMode(CENTER);
  fill(c);
   image(thingImg,x,y,w,h); 
 }
 
 void move(){
   if (isMovingLeft == true){
     x -= speed; // x= x-speed
   }
   
   if (isMovingRight == true){
     x += speed;// x = x+speed
   }
    
     left = x - w/2;
  right = x + w/2;
  top = y - h/2;
  bottom = y + h/2;
   
   left = x - w/2;
  right = x + w/2;
 
 }
  
  
}
