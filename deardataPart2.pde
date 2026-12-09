import java.util.ArrayList;

// Stores all journey objects
ArrayList<Journey> journeys = new ArrayList<Journey>();

int selectedStage = -1;
boolean spiralDesign = true;

// Colours for each journey stage
color walkColour = color(255, 90, 180);
color trainColour = color(50, 200, 255);
color uniColour = color(100, 255, 150);

color[] colours = {walkColour, trainColour, uniColour};

// Names of the journey stages
String[] stages = {"ALL JOURNEY STAGES", "WALK TO STATION", "TRAIN JOURNEY", "WALK TO UNIVERSITY"};

// Starts the sketch
void setup() {
  size(1000, 850);
  smooth();
  loadJourneyData();
}

// Loads journey data from the text file
void loadJourneyData() {
  String[] data = loadStrings("dear_data_daily_journey (1).txt");

  if (data == null) {
    println("Could not find the data file!");
    return;
  }

  // Reads each journey and creates an object
  for (int i = 1; i < data.length; i++) {
    String[] v = split(data[i], ',');
    if (v.length < 5) continue;

    int n = int(trim(v[0]));
    if (n <= 0) continue;

    journeys.add(new Journey(n, int(trim(v[1])),
      int(trim(v[2])), int(trim(v[3])), trim(v[4])));
  }

  println("Journeys loaded: " + journeys.size());
}

// Draws the sketch
void draw() {
  background(20, 25, 40);
  translate(width/2, height/2);
  drawBackground();

  // Draws every journey
  for (int i = 0; i < journeys.size(); i++)
    drawJourney(journeys.get(i), i);

  resetMatrix();
  drawInformation();
}

// Draws the background circles
void drawBackground() {
  noFill();
  stroke(65, 75, 95);
  strokeWeight(1);

  for (int r = 70; r < 380; r += 50)
    circle(0, 0, r * 2);
}

// Draws an individual journey
void drawJourney(Journey j, int index) {
  float angle = TWO_PI * index / journeys.size() - HALF_PI;
  float radius = spiralDesign ? 45 + index * 2.0 : 180;
  float x = cos(angle), y = sin(angle);
  float currentRadius = radius;

  // Stores the times for each stage
  int[] times = {j.walk, j.train, j.walkUni};

  // Draws each journey stage
  for (int s = 0; s < 3; s++) {
    if (selectedStage != -1 && selectedStage != s) continue;

    float endRadius = currentRadius + times[s] * 1.6;

    stroke(colours[s]);
    strokeWeight(4);
    line(x * currentRadius, y * currentRadius,
         x * endRadius, y * endRadius);

    noStroke();
    fill(colours[s]);
    circle(x * endRadius, y * endRadius, 4);

    currentRadius = endRadius + 2;
  }

  // Displays the station marker
  if (selectedStage == -1) {
    noStroke();
    fill(j.station.equals("Alperton") ? color(255, 190, 70) : color(220));
    circle(x * radius, y * radius, 5);
  }
}

// Displays the title, legend and averages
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

  // Displays the selected stage
  textSize(17);
  fill(255);
  text(stages[selectedStage + 1], 25, 155);

  // Displays the colour legend
  drawLegend(25, 190, walkColour, "Walk to station");
  drawLegend(25, 220, trainColour, "Train journey");
  drawLegend(25, 250, uniColour, "Walk to university");

  // Displays station colours
  fill(255, 190, 70);
  circle(32, 282, 9);
  fill(210);
  textSize(13);
  text("Alperton station", 45, 286);

  fill(220);
  text("Wembley Central is represented by white markers", 25, 310);

  // Calculates the total time for each stage
  float totalWalk = 0, totalTrain = 0, totalUni = 0;

  for (Journey j : journeys) {
    totalWalk += j.walk;
    totalTrain += j.train;
    totalUni += j.walkUni;
  }

  // Displays the average journey times
  if (journeys.size() > 0) {
    textSize(14);
    fill(255);

    text("AVERAGE JOURNEY TIMES", 100, height - 115);
    text("Walking to station: " + nf(totalWalk / journeys.size(), 0, 1) + " minutes", 100, height - 85);
    text("Train: " + nf(totalTrain / journeys.size(), 0, 1) + " minutes", 100, height - 60);
    text("Walking to university: " + nf(totalUni / journeys.size(), 0, 1) + " minutes", 100, height - 35);
  }

  // Displays the number of journeys loaded
  textAlign(RIGHT);
  fill(190);
  text("Journeys loaded: " + journeys.size(), width - 25, height - 35);
}

// Draws the legend items
void drawLegend(float x, float y, color c, String label) {
  noStroke();
  fill(c);
  circle(x + 7, y - 5, 10);
  fill(220);
  textSize(13);
  textAlign(LEFT);
  text(label, x + 22, y);
}

// Handles keyboard controls
void keyPressed() {
  // Changes the journey stage
  if (key == ' ') {   
    selectedStage++;   
    if (selectedStage > 2) selectedStage = -1; }

  // Changes the visualisation design
  if (key == 'd' || key == 'D') spiralDesign = !spiralDesign;
}
