void intro(){
  // intro bg gif
  image(background_gif[f], 0, 0, width, height);
  f++;
  if (f == 24) f = 0;
  
  intro.play();
  
  //title
  fill(red);
  textFont(st_font);
  textSize(150);
  text("COLOUR GAME", width/2, 300);
  
  //start game button
  fill(red);
  button(400, 700, 200, 75);
  fill(black);
  textSize(50);
  text("START", width/2, 737.5);
  
  text_size = 0.1;
  score = 0;
}
