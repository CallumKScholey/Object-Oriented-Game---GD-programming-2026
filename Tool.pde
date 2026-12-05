
class Tool {
PVector homePos; //resting spot
PVector pos; //position
PVector vel; //velocity
PVector acc; //acceleration wow

int type; //which tool?
float radius = 40; // overlap checks and such
boolean dragging; //player holding tool
boolean touchingPet;

Tool(int tool, float x, float y) {
type = tool;
homePos = new PVector(x,y);
pos = new PVector(0,0);
vel = new PVector(0,0);
acc = new PVector(0,0);
dragging = false;
touchingPet = false;
}

void update(){
PVector go;
float power;
float delay;
if(dragging) {
go = new PVector(mouseX,mouseY); // chase mouse
power = 0.12;
delay = 0.7;
}
else {
go = homePos;
power = 0.03;
delay = 0.85;
}
acc = PVector.sub(go, pos);
acc.mult(power);
vel.add(acc);
vel.mult(delay);
pos.add(vel);
}

void display() {
  float size;
if(dragging) {size = 95;}
else {size = 80;}
if(dragging) {
pushStyle();
noStroke();
fill(0,60);
ellipse(pos.x +8, pos.y +12, size, size *0.6); // shadow
popStyle();
}
drawTool(type, pos.x, pos.y, size);
}

boolean isMouseOver() {
return dist(mouseX,mouseY,pos.x,pos.y) < radius;
}

boolean isFood() {
return type == treatA || type == treatB;
}

float getCareAmount() {
if(isFood()) {
return 1.5; // set amount for feeding
}
return constrain(vel.mag() *0.15, 0, 2.5); // takes the magnitude of tools velocity - the faster the better like youre scrubbing
}

void reset() {
pos.set(homePos);
vel.set(0,0);
acc.set(0,0);
dragging = false;
touchingPet = false;
}

}

void drawTool(int type, float x, float y, float size) {
PImage img = null;
  if (type == wash) img = spongeImg;
  else if (type == brush) img = brushImg;
  else if (type == treatA) img = treatAImg;
  else if (type == treatB) img = treatBImg;
  image(img,x,y,size,size);
  return;
}
