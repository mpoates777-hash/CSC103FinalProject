class Valuables {
  // variables
  int x;
int y;
int w;
int h;
color c;
int speed;
  
  boolean shouldRemove;
  
  // for collision
int left;
int right;
int top;
int bottom;
  
  // constructor
  Valuables(){
    x= int(random(50,width - w/2 ));
    y= int(random(h/2, 0));
    h = 45;
    w = 65;
    c= color(0,0,255);
    
    speed = 5;
    
    //for collision
  left = x - w/2;
  right = x + w/2;
  top = y - h/2;
  bottom = y +h/2;
  
  shouldRemove = false;
 }
  
  // draws the object
  void render(){
    rectMode(CENTER);
   fill(c);
   image(vaseImg,x,y,w,h);;
  }
  
   void move(){
    y = y + 3;
    
  left = x -w/2;
  right = x +w/2;
  top = y - h/2;
  bottom = y +h/2;
  }

void collectValuables(Player aPlayer){
  // if tthe object collides with player then 
  // print out "success"
  
  
  if( top <= aPlayer.bottom &&
      bottom >=  aPlayer.top &&
      left <=  aPlayer.right &&
      right >=  aPlayer.left){
        
       aPlayer.shouldRemove = true;
        shouldRemove = true;
      }
}


  
  
  
}
