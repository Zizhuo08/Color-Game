Boolean change_word = true;
int matching; //0 matching, 1 not matching
float text_size = 0.1;

void game(){
  intro.pause();
  background(0);
  fill(white);
  rect(0,height/2,width,height/2);
  textFont(st_font);
  textSize(100);
  text("MATCH", width/2, height/4);
  fill(black);
  text("DON'T MATCH", width/2, 3*height/4);
  
  if (change_word){
    matching = (int) random(0, 2);
    if (matching == 0){
       random_color = (int) random(0, num_of_colors);
       random_word = random_color;
    }else{
      random_color = (int) random(0, num_of_colors);
      random_word = (int) random(0, num_of_colors);
      while (random_color == random_word){
        random_word = (int) random(0, num_of_colors);
      }
      
    }
    change_word = false;
  }
  textFont(st_font);
  fill(colors[random_color]);

  textSize(text_size);
  text(words[random_word], width/2, height/2 - 6);
  text_size *= 1.1;
  if (text_size >= 2000){
    mode = GAMEOVER;
  }
}

    
