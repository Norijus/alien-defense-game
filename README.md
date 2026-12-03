# alien-defense-game
Object-oriented 2D tap-to-destroy game built in Processing (Java), featuring enemy class inheritance, sprite animation, power-ups, screen state transitions, and score persistence.

![Gameplay Demo](assets/demo.gif)

## Requirements

- **Processing:** Processing 3.x
- **Assets:** Project image files inside data (Sprites such as the Earth, Enemy, Player etc. as well as animation frames) and 'score.csv' in your sketch folder


## How To Run

1. Open 'Alien_Defense.pde' in the Processing IDE.
2. Click **Run** (or press 'Ctrl+R' / 'Cmd+R' ).

## Gameplay & Features

- **Click to Defend:** Click on incoming enemies to destroy them and ear points; click power-ups when they spawn.
- **Enemy Waves & Scaling:** Enemies spawn in waves ('waveNum') across ('gameRounds'), with higher rounds introducing bouncing enemies and scaling speed and score multipliers every 5 rounds.
- **Health & High Score:** Collisions with enemies reduce player health, and high scores are saved to 'score.csv'.

## Project Structure

```text
Alien_Defense/
├── data/
├── Alien_Defense.pde
├── Animation.pde
├── BaseEnemy.pde
├── Class_Player.pde
├── EndScreen.pde
├── Enemy.pde
├── EnemyBounce.pde
├── Menu.pde
├── PowerUps.pde
└── score.csv
```
