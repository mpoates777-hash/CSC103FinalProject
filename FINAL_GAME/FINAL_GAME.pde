import processing.sound.*;

SoundFile pew;
SoundFile Eternity;

PImage houseImg;
PImage roadImg;
PImage basketImg;
PImage thingImg;
PImage vaseImg;
PImage bloackerImg;
PImage catImg;
PImage caveImg;
PImage backgroundImg;
// declare my vars
Player p1;
Player p2;
Score s1;


int startTime;
int endTime;
int interval = 25000;
boolean isState1 = false;

Cat c1;

Valuables v1;
Valuables v2;

Obstacle ob1;
ArrayList<Bullet> bulletList;
ArrayList<Valuables> valuablesList;
ArrayList<Obstacle> obstacleList;
ArrayList<Cat> catList;
ArrayList<Player> playerList;
int state = 0;

 
void setup(){
  size(1200,800);
startTime = millis();
// sound for shooting
pew = new SoundFile(this, "pewSound.wav");
pew.rate(4);

Eternity = new SoundFile(this, "Eternity.mp3");

  textAlign(CENTER);
  fill(color(255));
  textSize(75);
  
  
  // for the first level background
  houseImg = loadImage("house.jpeg");
  houseImg.resize(width,height);
  
  roadImg = loadImage("road.jpeg");
  roadImg.resize(width,height);
  
  backgroundImg = loadImage("catbackground.jpeg");
  backgroundImg.resize(width,height);
  
 caveImg = loadImage("cave.jpeg");
 //caveImg.resize(width,height);
  
  basketImg = loadImage("basket.png");
  bloackerImg = loadImage("bloacker.png");
  catImg = loadImage("cat.jpeg");
  thingImg = loadImage("thing.png");
  vaseImg = loadImage("vase.png");
  
  //for the first level
  s1 = new Score();
  
p1 = new Player(width/2,height-100,150,100);
v1 = new Valuables();



//for the second level
p2 = new Player(width/2,3*height/4 +100,150,100);
ob1 = new Obstacle();

//3rd level
c1 = new Cat(200,100,200,200);

 obstacleList = new ArrayList<Obstacle>();
 valuablesList = new ArrayList<Valuables>();
 bulletList = new ArrayList<Bullet>();
 catList = new ArrayList<Cat>();
 playerList = new ArrayList<Player>();
 
 playerList.add(p1);
 catList.add(c1);
 valuablesList.add(v1);
 obstacleList.add(ob1);
}

void draw(){
 if(Eternity.isPlaying() == false){
    Eternity.play();
  }
 switch(state){
   
 case 0:
 background(backgroundImg);
 text("Press n to Start", width/2, height/2, color(42));
 text("move with a & d keys", 5*width/8, 3*height/4, color(42));
 break;
  
 case 1://this is level one
 background(houseImg);
 fill(255);
 text("collect 6 falling vases", width/2, height/4);
 //these are for the player
 p1.render();
 p1.move();
 
 
 s1.render();
 
//loop that goes through all Valuables
 
   for(Valuables aValuables : valuablesList){
  aValuables.render();
  aValuables.move();
  
  for(Player aPlayer : playerList){
   
     aValuables.collectValuables(aPlayer);
   }
 }
  //Gets rid of collected objects
  for(int i = valuablesList.size()-1; i>=0; i=i-1){
   Valuables aValuables = valuablesList.get(i);
   
   if(aValuables.shouldRemove == true){
     s1.pScore += 1;
     valuablesList.remove(aValuables);
   }
  }
  // to add new ones
   if(valuablesList.size() > 0) {
     Valuables lastValuables = valuablesList.get(valuablesList.size() - 1);
     
     if(lastValuables.y > height/2){
       valuablesList.add(new Valuables());
     }
   }
   
   if(s1.pScore == s1.winScore){
   state = 2;
 }
  
 break;
 
 case 2: 
 background(roadImg);
 fill(255);
 text("survive for 25 seconds", width/2, height/4, color(255));
  p2.render();
 p2.move();
 
if(isState1 == true){
  state = 4;
}
else{
 state = 2; 
}

endTime=millis();

 if(endTime - startTime >= interval){
    //flip boolean
    isState1 = !isState1;
   
  }


   for(Obstacle anObstacle : obstacleList){
   anObstacle.render();
   anObstacle.move();
   anObstacle.playerCollide(p2); 
 }
 
 if(obstacleList.size() > 0) {
     Obstacle lastObstacle = obstacleList.get(obstacleList.size() - 1);
     
     if(lastObstacle.y > height/3){
       obstacleList.add(new Obstacle());
     }
   }
   
 if(p2.y + p2.h/2 >= height){
     state = 3;
   } 
 break;
 case 3:
 background(backgroundImg);
 fill(255);
 text("loser",width/2,height/4);
 text("click r to restart",width/2,height/2);
 
 break;
 case 4:
 background(backgroundImg);
 fill(255);
 text("Winner",width/2,height/4);
 text("click n to continue",width/2,height/2);
 text("press space to shoot", 5*width/8, 3*height/4, color(255));
 break;
 
 case 5:

 background(4);
 
 p2.render();
 p2.move();
 
 
 for(Cat aCat : catList){
  aCat.render();
  aCat.move();
}

 for(Bullet aBullet : bulletList){
    aBullet.render();
    aBullet.move();
    aBullet.checkRemove();
   
    for (Cat aCat : catList){
       aBullet.shootCat(aCat);
    }
  }
  
 
 for(int i = bulletList.size()-1; i>=0; i=i-1){
   Bullet aBullet = bulletList.get(i);
   
    if(aBullet.shouldRemove == true){
     bulletList.remove(aBullet); 
    }
  }
   for(int i = catList.size()-1; i>=0; i=i-1){
   Cat aCat = catList.get(i);
   
   //if(aCat.shouldRemove == true){
     
   //  catList.remove(aCat);
   //}
   
   if(c1.w == aCat.winScore){
   state = 6;
 }
  
  }
  
 break;
 
 
 case 6:
 background(backgroundImg);
  fill(255);
 text("Winner",width/2,height/2);
 text("click s to start",5*width/8,3*height/4);
 setup();
 break;
 } 
 }
 
 
void keyPressed(){
  if(key == 'a'){
   p1.isMovingLeft = true; 
   p2.isMovingLeft = true; 
  }
  
  if(key == 'd'){
    p1.isMovingRight = true;
    p2.isMovingRight = true;
  }
  if(key == 'n'){
    state += 1;
  }
 
 if(key == 'r'){
   state = 2;
   setup();
 }
 
  if(key == 's'){
   state = 0;
 }
 if(key == ' '){
    bulletList.add(new Bullet(p2.x,p2.y) );
     pew.play();
  }
 
  
}
  
  void keyReleased(){
  if(key == 'a'){
   p1.isMovingLeft = false; 
   p2.isMovingLeft = false; 
  }
  
  if(key == 'd'){
    p1.isMovingRight = false;
    p2.isMovingRight = false;
  }
  
  }
