class Tool {
PVector homePos; //resting spot
PVector pos; //position
PVector vel; //velocity

int type; //which tool?
float radius = 40; // overlap checks and such
boolean dragging; //player holding tool
boolean touchingPet;

Tool(int tool, float x, float y) {
type = tool;
homePos = new PVector(x,y);
pos = new PVector(0,0);
vel = new PVector(0,0);
dragging = false;
touchingPet = false;
}


void display() {
  float size;
if(dragging) {s = 95;}
else {s = 80;}
if(dragging) {
pushStyle();
noStroke();
fill(0,60);
ellipse(pos.x +8, pos.y +12, size, size *0.6) // shadow
popStyle();
}
drawTool(type, pos.x, pos.y, size);
}

void drawTool(int type, float x, float y, float size) {
PImage img;
  if (type == WASH) img = spongeImg;
  else if (type == BRUSH) img = brushImg;
  else if (type == TREAT_A) img = treatAImg;
  else if (type == TREAT_B) img = treatBImg;
  image(img,x,y,size,size);
  return;
}
}
