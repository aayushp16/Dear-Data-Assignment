# Dear-Data-Assignment
- Created using Processing (Java).
- Visualises 100 daily journeys to university.
- Displays three travel stages:
  - Walking to the station.
  - Train journey.
  - Walking to university.
- Uses data stored in a `.txt` file.
- Uses a `Journey` class in a separate `Journey.pde` tab.
- Uses `ArrayList<Journey>` to store journey objects.
- Uses different colours to represent each travel stage.
- Displays average travel times.

## Project Files
- `deardataPart2.pde` – Main program.
- `Journey.pde` – Journey class.
- `dear_data_daily_journey (1).txt` – Journey data.

## Controls
- *SPACE* – Change the displayed journey stage.
- *D* – Switch between visualisation designs.

## How to Run
- Open the project in Processing.
- Open `deardataPart2.pde`.
- Press Run.


##Design Process - SCAMPER

-Substitute: I replaced a normal table of my 100 university journeys with a spiral design. This makes the travel information more visual and interesting to explore.
- Combine: I combined the three stages of my commute (walking to the station, travelling by train and walking to university) into one visualisation so they can be compared together.
- Adapt: I used a circular layout to arrange all 100 journeys around the screen. This creates a repeated pattern that represents my daily trips to university.
- Modify: I used different colours for each journey stage: pink for walking to the station, blue for the train and green for walking to university. The length of each line changes depending on the time recorded.
- Put to Another Use: I used Processing functions such as line(), circle(), cos() and sin() to turn my journey times and station information into a visual piece of artwork.
- Eliminate: I removed the need to show every journey as written information. Instead, I used coloured lines and station markers to make the data easier to understand.
- Reverse / Rearrange: I added the SPACE key control so users can switch between all three journey stages and view them separately. This gives users different ways to explore the 100 journeys.

Credits 
-Used Ai Tool (Chatgpt) to help me debug and give suggestion ie mathematical processes  . An example would be ChatGPT helping me identify and fix a bug in my code that was preventing the journey stages from displaying correctly. It also suggested ways to improve my visualisation and make the design clearer.
