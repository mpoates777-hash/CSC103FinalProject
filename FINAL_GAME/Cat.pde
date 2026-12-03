class Cat{
  // variables
  int x;
  int y;
  int w;
  int h;
  
  int left;
  int right;
  int top;
  int bottom;
  int winScore = 2;
  
  boolean shouldRemove;
  boolean won;
  
  int xSpeed;
int ySpeed;

  Cat(int startingX, int startingY, int startingW, int startingH){
    x = startingX;
    y = startingY;
    w = startingW;
    h = startingH;
    
   left = x -w/2;
  right = x + w/2;
  top = y - h/2;
  bottom = y + h/2;
  
  shouldRemove = false;
  won = false;
  xSpeed=2;
  ySpeed=2;
  
  }
  void render(){
    rectMode(CENTER);
image(catImg,x,y,w,h);
}

void move(){
  y = y + ySpeed;
 x = x + xSpeed;
 
 if(y>=550){
   ySpeed=-abs(ySpeed);
 }
 if(y<=10){
  ySpeed=abs(ySpeed); 
 }
 if(x>= 1100){
  xSpeed=-abs( xSpeed);
 }
 if(x<=10){
  xSpeed=abs(xSpeed); 
 }
 
  left = x -w/2;
  right = x + w/2;
  top = y - h/2;
  bottom = y + h/2;
 }
 

 
 
}
  
