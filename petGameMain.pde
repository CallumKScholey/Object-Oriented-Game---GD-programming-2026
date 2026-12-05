int playing = 0; // game states
int gameOver = 1;

int wash = 0; //types of tools
int brush = 1;
int treatA = 2;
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

ArrayList<Pet> pets;
ArrayList<Tool> tools;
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
  
    tools = new ArrayList<Tool>();
  tools.add(new Tool(wash,    150, 715));
  tools.add(new Tool(brush,   300, 715));
  tools.add(new Tool(treatA, 500, 715));
  tools.add(new Tool(treatB, 650, 715));
  
  resetGame();
}

void draw(){
drawBG();
  if (gameState == playing) {
    playGame();
  } else {
    drawGameOver();
  }
}

void resetGame() {
  money = 0;
  missedPets = 0;
  playerWon = false;
  pets = new ArrayList<Pet>();
  for (Tool t : tools) {
    t.reset();             // send every tool back to the tray
  }
  spawnPet();
  gameState = playing;
}

// Creates a new pet and adds it to the list; it slides in from the left
void spawnPet() {
  currentPet = new Pet();
  pets.add(currentPet);
}

void playGame() {

  // update pets and remove others
  for (int i = pets.size() - 1; i >= 0; i--) {
    Pet p = pets.get(i);
    p.update();
    if (p.isGone()) {
      pets.remove(i);
    }
  }

  // update tools
  for (Tool t : tools) {
    t.update();
  }

  // tools used on pet apply care
  if (currentPet.state == petActive) {
    for (Tool t : tools) {
      boolean touching = t.dragging && currentPet.isTouchedBy(t);
      if (touching) {
        // third argument is true only on the first frame of contact - only get accuracy drop once instead of every frame
        currentPet.applyCare(t.type, t.getCareAmount(), !t.touchingPet);
      }
      t.touchingPet = touching;
    }
  }

  // draw pets then tools
  for (Pet p : pets) {
    p.display();
  }
  for (Tool t : tools) {
    if (!t.dragging) t.display();
  }
  for (Tool t : tools) {
    if (t.dragging) t.display();
  }

  drawHUD();

  // job done, pet leave, give money
  if (currentPet.state == petActive) {
    if (currentPet.isFinished()) {
      money += currentPet.calculatePayout();
      currentPet.leave();
      if (money >= goalMoney) {
        endGame(true);
      } else {
        spawnPet();
      }
    }
    // patience empty, leave, miss pet, no pay
    else if (currentPet.isOutOfTime()) {
      missedPets++;
      currentPet.leave();
      if (missedPets >= maxMissed) {
        endGame(false);
      } else {
        spawnPet();
      }
    }
  }
}

// switch to game over
void endGame(boolean won) {
  playerWon = won;
  gameState = gameOver;
}

// HUD with both text boxes
void drawHUD() {
  fill(30);
  text("$" + money + " / " + goalMoney, 20, 40);
  text("Missed: " + missedPets + "/" + maxMissed, 20, 75);
}

// Game over screen: graphics only (star = win, X = loss, arrow = press R)
void drawGameOver() {
  if (playerWon) {
    background(70, 160, 95);
      image(winImg, width / 2, 330);
  } else {
    background(170, 65, 65);
 image(loseImg, width / 2, 330);
  }

  // restart icon - Player presses R to restart.
  noFill();
  stroke(255);
  strokeWeight(10);
  arc(width / 2, 650, 100, 100, 0, PI * 1.5);
  noStroke();
  fill(255);
  triangle(width / 2 - 5, 628, width / 2 + 22, 650, width / 2 - 5, 672);
}

void mousePressed() {
  if (gameState != playing) return;
  // pick up first tool under the mouse
  for (int i = tools.size() - 1; i >= 0; i--) {
    Tool t = tools.get(i);
    if (t.isMouseOver()) {
      t.dragging = true;
      break;             // only one tool at a time
    }
  }
}

void mouseReleased() {
  // drop tool - go back to tray
  for (Tool t : tools) {
    t.dragging = false;
    t.touchingPet = false;
  }
}

void keyPressed() {
  if (gameState == gameOver) {
    resetGame();
  }
}

void drawBG(){
background(255);

fill(220,120,120);
for(int i=0;i<1700;i+=80){
rect(i,0,i+80,height); // wallpaper background
}
fill(150, 110, 70);
rect(width / 2, 560, 520, 50, 12);    // grooming table
fill(120, 85, 55);
rect(width / 2, 720, width, 160);    // tool tray

}
