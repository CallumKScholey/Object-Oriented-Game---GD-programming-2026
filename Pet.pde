class Pet {
  //motion
  PVector pos;      // position
  PVector vel;      // velocity
  PVector acc;      // acceleration
  PVector target;   // where the pet is going

  //  needs
  float dirtLevel;     // 100 = filthy, 0 = clean
  float hungerLevel;   // 100 = starving, 0 = full
  int groomRequest;    // Wwash or brush
  int foodRequest;     // treat A or B

  // --- state and scoring ---
  int state;               // entering, active, or leaving
 // boolean happy;           // used to pick the face / exit mood
  int startTime;           //  when the pet became active
  float patienceMax = 25000;   // ms the owner will wait
  int wrongActions;        // mistakes made 
  float basePay = 50;
  float bodyRadius = 110;
  
  ArrayList<PVector> dirtSpots; 
  
  Pet() {
    pos = new PVector(-150, 400);        // starts off screen to the left
    vel = new PVector(0, 0);
    acc = new PVector(0, 0);
    target = new PVector(width / 2, 400); // the grooming table
    
    dirtLevel = 100;
    hungerLevel = 100;
    groomRequest = int(random(2));            // 0 = wash, 1 = brush
    foodRequest = treatA + int(random(2));   // treat A or B
    state = petEnter;
    wrongActions = 0;
    
     // scatter dirt spots randomly on the pet
    dirtSpots = new ArrayList<PVector>();
    for (int i = 0; i < 6; i++) {
      PVector offset = PVector.random2D();
      offset.mult(random(15, 80));
      dirtSpots.add(new PVector(offset.x, offset.y, random(30, 50)));
    }
  }
  
   void update() {
    // acceleration = pull toward target and slows down as it approaches
    PVector power = PVector.sub(target, pos);
    power.mult(0.004);
    PVector delay = PVector.mult(vel, 0.12);
    acc = PVector.sub(power, delay);

    vel.add(acc);
    pos.add(vel);

    // start time when pet gets close to / reaches table
    if (state == PET_ENTERING && PVector.dist(pos, target) < 15) {
      state = PET_ACTIVE;
      startTime = millis();
    }
  }
  
    void display() {
    drawBody();
    drawDirt();
    drawBars();
    if (state != petLeaving) {
      drawRequestBubble();
    }
  }
  
  void drawPet() {
  image(petImg, pos.x, pos.y, bodyRadius *2, bodyRadius *2);
  }
  
  void drawDirt() {
  float perSpot = 100 / dirtSpots.size();
  pushStyle();
  noStroke();
  for(int i = 0; i<dirtSpots.size(); i++) {
  PVector dirt = dirtSpots.get(i);
  float dirtiness = constrain((dirtLevel - i *perSpot) / perSpot, 0.1);
  if (dirtiness <= 0) continue;
  float size = dirt.z * dirtiness;
  tint(255, 230 *dirtiness);
  image(dirtImg, pos.x +dirt.x, pos.y + dirt.y, size,size);
  }
  }
  
    // three bars left of the pet: patience + cleanliness, fullness
  void drawBars() {
    float bx = pos.x - 320;
    float patience = 1.0;
    if (state == petActive) {
      patience = constrain(1.0 - (millis() - startTime) / patienceMax, 0, 1);
    }
    drawBar(bx, 330, 150, 16, patience, color(220, 50, 50); // patience
    drawBar(bx, 360, 150, 16, 1.0 - dirtLevel / 100.0, color(70, 150, 240));    // cleanliness
    drawBar(bx, 390, 150, 16, 1.0 - hungerLevel / 100.0, color(240, 160, 50));  // fullness
  }
  
  void drawBar(float x, float y, float w, float h, float fraction, color c) { // w = width, h = height, c = color
  pushStyle();
  rectMode(CORNER);
  stroke(40);
  strokeWeight(2);
  fill(220);
  rect(x, y, w, h, 6);              // border of the bar
  noStroke();
  fill(c);
  rect(x + 1, y + 1, (w - 2) * constrain(fraction, 0, 1), h - 2, 5);   // filled part within bounds of border
  popStyle();
}

void drawRequestBubble() {
float bubbleX = pos.x +150;
float bubbleY = pos.y - 130;
pushStyle();
stroke(60);
strokeWeight(3);
fill(225);
rect(bubbleX, bubbleY, 13,75, 18);
 triangle(bubbleX - 50, bubbleY + 35, bubbleX - 25, bubbleY + 35, bubbleX - 70, bubbleY + 65); 
 noStroke();
 rect(bubbleX - 38, bubbleY +34, 30,6);
 popStyle();
 
    drawToolShape(groomRequest, bubbleX - 30, bubbleY, 45);
    drawToolShape(foodRequest, bubbleX + 30, bubbleY, 45);
    
        // green tick over any request already finished
    if (dirtLevel <= 0) drawTick(bubbleX - 30, bubbleY);
    if (hungerLevel <= 0) drawTick(bubbleX + 30, bubbleY);
}

  void drawTick(float x, float y) {
    pushStyle();
    stroke(40, 180, 70);
    strokeWeight(7);
    noFill();
    line(x - 14, y, x - 4, y + 12);
    line(x - 4, y + 12, x + 16, y - 14);
    popStyle();
  }
 
 // gameplay stuff //
    // apply the selected tools effect
  void applyCare(int toolType, float amount, boolean firstContact) {
    if (toolType == wash || toolType == brush) {
      if (dirtLevel <= 0) return;                 // already clean
      if (toolType == groomRequest) {
        dirtLevel = max(0, dirtLevel - amount);
      } else if (firstContact) {
        wrongActions++;
      }
    } else {
      if (hungerLevel <= 0) return;               // already full
      if (toolType == foodRequest) {
        hungerLevel = max(0, hungerLevel - amount);
      } else if (firstContact) {
        wrongActions++;
      }
    }
  }

  // Grooming tools work anywhere on the body; food must reach the mouth
  boolean isTouchedBy(Tool t) {
    if (t.isFood()) {
      PVector mouth = new PVector(pos.x, pos.y + 40);
      return PVector.dist(t.pos, mouth) < t.radius + 25;
    }
    return PVector.dist(t.pos, pos) < bodyRadius;
  }

  boolean isFinished() {
    return dirtLevel <= 0 && hungerLevel <= 0;
  }

  boolean isOutOfTime() {
    return state == petActive && (millis() - startTime) > patienceMax;
  }

  // Money earned: faster + more accurate = more
  int calculatePayout() {
    float timeTaken = (millis() - startTime) / 1000.0;
    float speedBonus = constrain(map(timeTaken, 5, 25, 2.0, 0.5), 0.5, 2.0);
    float accuracyMultiplier = constrain(1.0 - (wrongActions * 0.15), 0.2, 1.0);
    return round(basePay * speedBonus * accuracyMultiplier);
  }

  // Sends the pet sliding off to the right
  void leave() {
    state = petLeaving;
    target = new PVector(width + 300, pos.y);
  }

  // True once the pet has slid off-screen and can be removed from the list
  boolean isGone() {
    return state == petLeaving && pos.x > width + 150;
  }
}
}
