
import java.util.ArrayList;

ArrayList<Journey> journeys = new ArrayList<Journey>();

int selectedStage = -1; 
// -1 = All stages
// 0 = Walking to station
// 1 = Train
// 2 = Walking to university

boolean spiralDesign = true;

color walkColour = color(255, 90, 180);
color trainColour = color(50, 200, 255);
color uniColour = color(100, 255, 150);

void setup() {
  size(1000, 850);
  smooth();
  
  loadJourneyData();
}

void loadJourneyData() {
  String[] data = loadStrings("dear_data_daily_journey (1).txt");

  if (data == null) {
    println("Could not find the data file!");
    return;
  }

  for (int i = 1; i < data.length; i++) {
    
    String[] values = split(data[i], ',');

    if (values.length < 5) continue;

    int journeyNumber = int(trim(values[0]));
    int walk = int(trim(values[1]));
    int train = int(trim(values[2]));
    int walkUni = int(trim(values[3]));

    String station = trim(values[4]);

    if (journeyNumber <= 0) continue;

    journeys.add(new Journey(
      journeyNumber, walk, train, walkUni, station
    ));
  }

  println("Journeys loaded: " + journeys.size());
}

void draw() {
  background(20, 25, 40);

  translate(width/2, height/2);

  drawBackground();

  for (int i = 0; i < journeys.size(); i++) {
    drawJourney(journeys.get(i), i);
  }

  resetMatrix();

  drawInformation();
}

void drawBackground() {
  noFill();
  stroke(65, 75, 95);
  strokeWeight(1);

  for (int r = 70; r < 380; r += 50) {
    circle(0, 0, r * 2);
  }
}

void drawJourney(Journey j, int index) {

  float angle = TWO_PI * index / journeys.size() - HALF_PI;

  float radius;

  if (spiralDesign) {
    radius = 45 + index * 2.0;
  } else {
    radius = 180;
  }

  float x = cos(angle);
  float y = sin(angle);

  float scale = 1.6;

  float currentRadius = radius;

  int[] times = {j.walk, j.train, j.walkUni};

  color[] colours = {
    walkColour,
    trainColour,
    uniColour
  };

  for (int s = 0; s < 3; s++) {

    if (selectedStage != -1 && selectedStage != s) {
      continue;
    }

    float segmentLength = times[s] * scale;

    stroke(colours[s]);
    strokeWeight(4);

    float startRadius = currentRadius;
    float endRadius = currentRadius + segmentLength;

    line(
      x * startRadius,
      y * startRadius,
      x * endRadius,
      y * endRadius
    );

    noStroke();
    fill(colours[s]);

    circle(
      x * endRadius,
      y * endRadius,
      4
    );

    currentRadius = endRadius + 2;
  }

  // Station marker
  if (selectedStage == -1) {
    noStroke();

    if (j.station.equals("Alperton")) {
      fill(255, 190, 70);
    } else {
      fill(220);
    }

    circle(x * radius, y * radius, 5);
  }
}

void drawInformation() {

  fill(255);
  textAlign(LEFT);
  textSize(25);

  text("MY DAILY JOURNEY", 25, 40);

  textSize(14);
  fill(190);

  text("100 JOURNEYS | DATA VISUALISATION", 25, 65);

  text("Press SPACE to change journey stage", 25, 95);
  text("Press D to change design", 25, 115);

  textSize(17);
  fill(255);

  if (selectedStage == -1) {
    text("ALL JOURNEY STAGES", 25, 155);
  } else if (selectedStage == 0) {
    text("WALK TO STATION", 25, 155);
  } else if (selectedStage == 1) {
    text("TRAIN JOURNEY", 25, 155);
  } else {
    text("WALK TO UNIVERSITY", 25, 155);
  }

  // Legend
  drawLegend(25, 190, walkColour, "Walk to station");
  drawLegend(25, 220, trainColour, "Train journey");
  drawLegend(25, 250, uniColour, "Walk to university");

  fill(255, 190, 70);
  circle(32, 282, 9);

  fill(210);
  textSize(13);
  text("Alperton station", 45, 286);

  fill(220);
  text("Wembley Central is represented by white markers",
       25, 310);

  // Statistics
  float totalWalk = 0;
  float totalTrain = 0;
  float totalUni = 0;

  for (Journey j : journeys) {
    totalWalk += j.walk;
    totalTrain += j.train;
    totalUni += j.walkUni;
  }

  if (journeys.size() > 0) {

    textSize(14);
    fill(255);

    text("AVERAGE JOURNEY TIMES", 100, height - 115);

    text("Walking to station: " +
      nf(totalWalk / journeys.size(), 0, 1) + " minutes",
      100, height - 85);

    text("Train: " +
      nf(totalTrain / journeys.size(), 0, 1) + " minutes",
      100, height - 60);

    text("Walking to university: " +
      nf(totalUni / journeys.size(), 0, 1) + " minutes",
      100, height - 35);
  }

  textAlign(RIGHT);
  fill(190);
  text("Journeys loaded: " + journeys.size(),
       width - 25, height - 35);
}

void drawLegend(float x, float y, color c, String label) {
  noStroke();
  fill(c);
  circle(x + 7, y - 5, 10);

  fill(220);
  textSize(13);
  textAlign(LEFT);
  text(label, x + 22, y);
}

void keyPressed() {

  if (key == ' ') {
    selectedStage++;

    if (selectedStage > 2) {
      selectedStage = -1;
    }
  }

  if (key == 'd' || key == 'D') {
    spiralDesign = !spiralDesign;
  }
}

// Journey data structure
class Journey {

  int number;
  int walk;
  int train;
  int walkUni;
  String station;

  Journey(int n, int w, int t, int u, String s) {
    number = n;
    walk = w;
    train = t;
    walkUni = u;
    station = s;
  }
}
  
