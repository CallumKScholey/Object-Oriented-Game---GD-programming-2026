int playing = 0; // game states
int gameover = 1;

int wash = 0; //types of tools
int brush = 1;
int treatA = 2
int treatB = 3;

int petEnter = 0; // pet states to follow
int petActive = 1;
int petLeave = 2;

// variables
int gameState; // 0 = playing, 1 = over
boolean playerWon;
int money; // money
int goalMoney = 500; //reach to win
int missedPets; //unfinished jobs
int maxMissed = 3; // reach to lose

Arraylist<Pet> pets;
Arraylist<Tool> tools;
Pet currentPet;

//images - loads all image variables
PImage petImg;
PImage dirtImg;
PImage spongeImg;
PImage brushImg;
PImage treatAImg;
PImage treatBImg;
PImage winImg;
PImage loseImg;

void setup(){
size(800,800); // background
imageMode(CENTER); // image pos
rectMode(CENTER); // rect pos
textSize(28); // font size

// loads the image files
  petImg    = loadImage("pet.png");
  dirtImg   = loadImage("dirt.png");
  spongeImg = loadImage("sponge.png");
  brushImg  = loadImage("brush.png");
  treatAImg = loadImage("treatA.png");
  treatBImg = loadImage("treatB.png");
  winImg    = loadImage("win.png");
  loseImg   = loadImage("lose.png");
  
  
}

void draw(){
drawBG();
}



void drawBG(){
background(255);

fill(220,120,120);
for(int i=0;i<width;i+=80){
if(i%2==0){
rect(i,0,i+80,height);
}
}
}
