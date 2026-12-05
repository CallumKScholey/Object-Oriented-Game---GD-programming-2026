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
