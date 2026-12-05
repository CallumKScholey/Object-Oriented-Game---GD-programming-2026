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

}
}
