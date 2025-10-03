void button(int x, int y, int w, int h){
  if (touchingButton(x,y,w,h)){
    stroke(255);
  }else{
    stroke(0);
  }
  strokeWeight(5);
  rect(x,y,w,h);
}

Boolean touchingButton(int x, int y, int w, int h){
  if (mouseX > x && mouseX < x+w && mouseY > y && mouseY < y+h){
    return true;
  }else{
    return false;
  }
}
