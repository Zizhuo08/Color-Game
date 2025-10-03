import ddf.minim.*;
import ddf.minim.analysis.*;
import ddf.minim.effects.*;
import ddf.minim.signals.*;
import ddf.minim.spi.*;
import ddf.minim.ugens.*;

Minim minim;
AudioPlayer intro;
AudioPlayer success;
AudioPlayer failure;

int mode;
final int INTRO = 0;
final int GAME = 1;
final int GAMEOVER = 2;

int score;
int best_score;

//colors
color red = #FF0000;
color green = #00FF00;
color blue = #0000FF;
color purple = #EF00F0;
color yellow = #FFFF00;
color orange = #FF8D00;
color black = 0;
color white = 255;

int num_of_colors = 6;

int random_word;
int random_color;

String[] words = {"RED", "GREEN", "BLUE", "PURPLE","YELLOW","ORANGE"};
color[] colors = {red, green, blue, purple, yellow, orange};

//bg gif
PImage[] background_gif;
PImage[] gameover_gif;
int f;

//font
PFont st_font;

void setup(){
  size(1000,1000);
  frameRate(60);
  mode = 0;
  
  minim = new Minim(this);
  intro = minim.loadFile("MUSIC.mp3");
  success = minim.loadFile("SUCCESS.wav");
  failure = minim.loadFile("FAILURE.wav");
  
  //load intro bg gif
  background_gif = new PImage[24];
  int i = 0;
  while (i < 24){
    background_gif[i] = loadImage("frame_"+i+"_delay-0.1s.gif");
    i++;
  }
  
  //load font
  st_font = createFont("st.ttf", 100);
}

void draw(){
  textAlign(CENTER, CENTER);
  if (mode == INTRO){
    intro();
  }else if(mode == GAME){
    game();
  }else if(mode == GAMEOVER){
    gameover();
  }else{
    print("wrong mode");
  }
}

void mousePressed(){
  if (mode == INTRO && touchingButton(400, 700, 200, 75)){
    mode = GAME;
  }else if (mode == GAME && matching == 0){
    if (touchingButton(0,0,width,height/2)){
      score ++;
      text_size = 1;
      change_word = true;
      success.rewind();
      success.play();
      
    }else{
      failure.rewind();
      mode = GAMEOVER;
    }
  }else if (mode == GAME && matching == 1){
    if (touchingButton(0,height/2,width,height/2)){
      score ++;
      text_size = 1;
      change_word = true;
      success.rewind();
      success.play();
    }else{
      failure.rewind();
      mode = GAMEOVER;
    }
  }else if (mode == GAMEOVER && touchingButton(400, 700, 200, 75)){
    mode = INTRO;
    intro.rewind();
  }
}
