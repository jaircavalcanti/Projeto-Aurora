# Repository Guidelines

## Project Scope

Projeto Aurora is a Godot 4 prototype using GDScript. Sprint 0 is limited to repository structure, planning documents, and project setup. Do not implement gameplay, player controllers, combat, UI systems, or level logic yet.

## Project Structure

- `game/`: future Godot scenes, scripts, resources, and imported assets used by the game.
- `docs/`: vision, design rules, roadmap, and planning notes.
- `concept-art/`: exploratory art and visual direction material.
- `references/`: external references and research material.
- `design/`: diagrams, system sketches, flowcharts, and wireframes.
- `scripts/`: development utilities that are not part of the runtime game.

## Development Commands

Open the project through Godot 4 by selecting `project.godot`. There are no automated build or test commands in Sprint 0. Use the Godot editor for validation until command-line workflows are introduced.

## Coding Style

When gameplay work begins, use GDScript with clear, typed variables where practical. Prefer small scripts with one responsibility, PascalCase scene names, PascalCase class names, and snake_case variables/functions. Keep node names descriptive and stable because scripts will refer to them.

## Documentation Rules

Update `docs/vision.md`, `docs/design_rules.md`, and `docs/roadmap.md` before adding new systems. Keep decisions short, dated when useful, and specific enough that another contributor can continue the work.

## Assets and Generated Files

Do not commit Godot generated cache folders such as `.godot/` or imported binary clutter unless intentionally required. Store source art in `concept-art/` or `references/`; runtime-ready assets should later move under `game/`.

## Pull Request Expectations

Keep changes focused. PRs should explain the goal, list changed folders, and mention whether gameplay was intentionally avoided for Sprint 0.
