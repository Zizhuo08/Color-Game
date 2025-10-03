void gameover(){
  
  failure.play();
  
  if (score > best_score){
    best_score = score;
  }
  
  image(background_gif[f], 0, 0, width, height);
  f++;
  if (f == 24) f = 0;
  fill(red);
  textSize(150);
  text("GAME OVER!", width/2, height/2 - 100);
  textSize(50);
  text("Best score: " + best_score, width/2, height/2 + 50);
  text("Score: " + score, width/2, height/2 + 100);
  
  //restart game button
  fill(red);
  button(400, 700, 200, 75);
  fill(black);
  textSize(40);
  text("RESTART", width/2, 737.5);
}
