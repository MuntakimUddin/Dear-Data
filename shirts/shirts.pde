// Dear Data 100 - Football Shirts
// Loads data/football_shirts.csv and draws one circle per observation.
// Colour = home / away / other kit.

Table shirts;

void setup() {
  size(900, 500);
  shirts = loadTable("football_shirts.csv", "header");
  println("Observations so far: " + shirts.getRowCount());
  println("Home kits: " + countKit("H"));
  println("Away kits: " + countKit("A"));
}

// A method that returns a value: counts rows whose 'kit' column matches
int countKit(String kitCode) {
  int count = 0;
  for (TableRow row : shirts.rows()) {
    if (row.getString("kit").equals(kitCode)) {
      count++;
    }
  }
  return count;
}

void draw() {
  background(250);
  noStroke();
  int cols = 20;
  float gap = width / (cols + 1.0);
  int i = 0;
  for (TableRow row : shirts.rows()) {
    String kit = row.getString("kit");
    if (kit.equals("H")) fill(200, 40, 50);
    else if (kit.equals("A")) fill(40, 90, 190);
    else fill(150);
    float x = gap * (1 + i % cols);
    float y = gap * (1 + i / cols);
    ellipse(x, y, gap * 0.7, gap * 0.7);
    i++;
  }
}
