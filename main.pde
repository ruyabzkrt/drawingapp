//variables
boolean colorred = false;
boolean colorblack = false;
boolean colorgreen = false;
boolean s2 = false;
boolean s5 = false;
boolean pattern = false;
boolean eraser = false;
boolean line = true;


void setup() {
  size(800, 400); 
  strokeWeight(5); 
  background(255); 
  //the text for clarifying what the code does, on the screen
  //drawing instruction
  //then user can erase this text using the eraser
  fill(0);
  textSize(15);
  text("If you want to draw with different options > press the required key once. ", 20, 20); 
  text("line brush> press 'L'", 20, 40); 
  text("pattern brush> press 'P'", 20, 55); 
  text("thin stroke> press '2'", 20, 80); 
  text("thick stroke> press '5'", 20, 95);
  fill(171);
  text("eraser> press 'E'", 200, 40); 
  fill(0);
  text("color black> press 'B'", 200, 65); 
  fill(0,170,0);
  text("color green> press 'G'", 200, 80); 
  fill(209, 74, 65);
  text("color red> press 'R'", 200, 95); 
}

void draw() { 
  
  //draws a pattern or line depending on your choice when mouse pressed
  if(mousePressed == true) {
    if (line == true) {
      line(mouseX, mouseY, pmouseX, pmouseY);
    }      
    if (pattern == true) {
      circle (mouseX,mouseY,30);
    }
  }
  
  //arranging the stroke weight
  if (s2 == true) {
    strokeWeight(2); 
  }
  if (s5 == true) {
    strokeWeight(5); 
  }
  //arranging colors
  if (colorblack == true) {
    stroke(0);
    fill(255);
  }
  if (colorred == true) {
    stroke(255, 51, 51);
    fill(209, 74, 65);
  }
  if (colorgreen == true) {
    stroke(0, 153, 0);
    fill(0,170,0);
  }
  //eraser with white
  if (eraser == true) {
    stroke(255);
    fill(255);
  }
  //saves the drawing with the last version
    save("drawing.jpg");
  
}
  
  void keyPressed() {
  //color changes to red if you press R key
  if ((key == 'R') || (key == 'r')) {
    colorred = true;
  } 
  //color changes to black if you press B key
  if ((key == 'B') || (key == 'b')) {
    colorblack = true;
  } 
  //color changes to green if you press G key
  if ((key == 'G') || (key == 'g')) {
    colorgreen = true;
  } 
  //press 2 to make the lines thinner
  if ((key == '2') || (key == '2')) {
    s2 = true;
  } 
  //press 5 to make the lines thicker
  if ((key == '5') || (key == '5')) {
    s5 = true;
  } 
  //click e to activate eraser
  if ((key == 'e') || (key == 'E')) {
   eraser = true;
  }  
  
  //press p to draw pattern
  if ((key == 'p') || (key == 'P')) {
    pattern = true;
    line = false;
  } 
  //press l to draw lines
  if ((key == 'l') || (key == 'L')) {
    line = true;
    pattern = false;
  }

}

void keyReleased() { 
  colorred = false;
  colorblack = false;
  colorgreen = false;
  s2= false;
  s5= false;
  eraser= false;
}
