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
}
