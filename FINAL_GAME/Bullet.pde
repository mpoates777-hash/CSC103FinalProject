class Bullet {
  // variables
  int x;
  int y;
  int d;
  int speed;

boolean shouldRemove;

int left;
int right;
int top;
int bottom;
color c = color(150);
//constructor
Bullet(int startingX, int startingY){
  x = startingX;
  y = startingY;
  
  d = 10;
  
  speed = 15;
  
  shouldRemove = false;
  
  left = x -d/2;
  right = x +d/2;
  top = y - d/2;
  bottom = y +d/2;
  }

void render(){
  fill(c);
  circle(x,y,d);
}

void move(){
  y -= speed; // y = y-speed
  
    left = x -d/2;
  right = x +d/2;
  top = y - d/2;
  bottom = y +d/2;
}


void checkRemove(){
  if ( y < 0){
    shouldRemove = true;
  }
}

void shootCat(Cat aCat){
  // if the bullet collides with the enemy 
  // then flag the enemy to be removed
  if (top <= aCat.bottom &&
      bottom >=  aCat.top &&
      left <=  aCat.right &&
      right >=  aCat.left){
        aCat.shouldRemove = true;
        shouldRemove = true;
      }
      
    if(shouldRemove == true){
    aCat.h -= 3;
    aCat.w -= 3;
    
  }
  
}

}
