Table table;
ArrayList<Team> teams = new ArrayList<Team>();

void setup() {
  size(1100, 700);
  table = loadTable("football_shirts.csv", "header");
  println("Observations so far: " + table.getRowCount());
  println("Home kits: " + countKit("H"));
  println("Away kits: " + countKit("A"));

  makeTeams();

  for (TableRow row : table.rows()) {
    Shirt s = new Shirt(row);
    Team t = findTeam(s.team);
    if (t != null) {
      t.addShirt(s);
    }
  }
}

void makeTeams() {
  teams.add(new Team("Arsenal",      color(220, 30, 40),   color(245, 205, 50),  0));
  teams.add(new Team("Chelsea",      color(30, 70, 190),   color(245, 245, 245), 1));
  teams.add(new Team("Liverpool",    color(200, 20, 45),   color(0, 130, 120),   2));
  teams.add(new Team("West Ham",     color(120, 30, 65),   color(130, 200, 235), 3));
  teams.add(new Team("FC Barcelona", color(165, 30, 90),   color(245, 195, 45),  4));
  teams.add(new Team("Man City",     color(110, 180, 230), color(45, 45, 70),    5));
  teams.add(new Team("PSG",          color(15, 35, 95),    color(240, 240, 240), 6));
  teams.add(new Team("Man United",   color(210, 30, 30),   color(35, 35, 35),    7));
}

Team findTeam(String name) {
  for (Team t : teams) {
    if (t.name.equals(name)) {
      return t;
    }
  }
  return null;
}

int countKit(String kitCode) {
  int count = 0;
  for (TableRow row : table.rows()) {
    if (row.getString("kit").equals(kitCode)) {
      count++;
    }
  }
  return count;
}

void draw() {
  background(245, 242, 235);

  fill(30);
  textAlign(LEFT, BASELINE);
  textSize(26);
  text("The Football Shirt Wardrobe", 20, 40);
  textSize(13);
  fill(90);
  text(table.getRowCount() + " shirts spotted: " + countKit("H") + " home, " + countKit("A") + " away", 20, 62);

  for (Team t : teams) {
    t.display();
  }
// desc
  fill(60);
  textAlign(LEFT, BASELINE);
  textSize(12);
  text("Home shirt = the team's main colour.  Away shirt = the colours flipped to the team's second colour.", 20, 600);
  text("Number on the shirt = the shirt number.   Yellow collar = female wearer, white collar = male wearer.", 20, 620);
  text("Move the mouse over a shirt to see its details.", 20, 640);

// details when mouse hovering
  for (Team t : teams) {
    for (Shirt s : t.shirts) {
      if (s.isOver()) {
        fill(30);
        textSize(15);
        text(s.getInfo(), 20, 680);
      }
    }
  }
}


// class: team holds one teams colours and the shirts on its line
class Team {
  String name;
  color homeCol;
  color awayCol;
  float lineY;
  ArrayList<Shirt> shirts = new ArrayList<Shirt>();

  Team(String name, color homeCol, color awayCol, int rowNumber) {
    this.name = name;
    this.homeCol = homeCol;
    this.awayCol = awayCol;
    this.lineY = 110 + rowNumber * 61;
  }

  void addShirt(Shirt s) {
    s.x = 150 + shirts.size() * 33;
    s.y = lineY;
    if (s.kit.equals("H")) {
      s.body = homeCol;
    } else {
      s.body = awayCol;
    }
    shirts.add(s);
  }

  void display() {
// team name
    fill(30);
    noStroke();
    textAlign(LEFT, CENTER);
    textSize(14);
    text(name + " (" + shirts.size() + ")", 20, lineY + 18);

    stroke(110);
    strokeWeight(2);
    line(140, lineY - 3, 150 + shirts.size() * 33, lineY - 3);
    strokeWeight(1);

    for (Shirt s : shirts) {
      s.display();
    }
  }
}


// Class: shirt - rows of the data
class Shirt {
  String team, kit, season, wearer, date, time;
  int number;
  float x, y;
  color body;

  Shirt(TableRow row) {
    team = row.getString("team");
    kit = row.getString("kit");
    wearer = row.getString("wearer");
    date = row.getString("date");
    time = row.getString("time");
    number = row.getInt("number");
    season = row.getString("season");
    if (season == null || season.equals("")) {
      season = "not recorded";
    }
  }

  boolean isOver() {
    return mouseX >= x && mouseX <= x + 30 && mouseY >= y && mouseY <= y + 32;
  }

  String getInfo() {
    String kitName = "Away";
    if (kit.equals("H")) {
      kitName = "Home";
    }
    String who = "male";
    if (wearer.equals("F")) {
      who = "female";
    }
    return team + " #" + number + " | " + kitName + " kit | " + date + " at " + time + " | Season: " + season + " | Wearer: " + who;
  }

  void display() {
// shirt shape
    stroke(40);
    fill(body);
    beginShape();
    vertex(x + 0, y + 8);
    vertex(x + 8, y + 0);
    vertex(x + 12, y + 0);
    vertex(x + 15, y + 4);
    vertex(x + 18, y + 0);
    vertex(x + 22, y + 0);
    vertex(x + 30, y + 8);
    vertex(x + 25, y + 13);
    vertex(x + 22, y + 10);
    vertex(x + 22, y + 32);
    vertex(x + 8, y + 32);
    vertex(x + 8, y + 10);
    vertex(x + 5, y + 13);
    endShape(CLOSE);

// male or female
    if (wearer.equals("F")) {
      fill(250, 200, 0);
    } else {
      fill(255);
    }
    triangle(x + 11, y + 0, x + 15, y + 6, x + 19, y + 0);

    // shirt number, black or white depending on how dark the shirt is
    float bright = (red(body) + green(body) + blue(body)) / 3.0;
    if (bright > 140) {
      fill(0);
    } else {
      fill(255);
    }
    noStroke();
    textAlign(CENTER, CENTER);
    textSize(10);
    text(number, x + 15, y + 21);
  }
}
