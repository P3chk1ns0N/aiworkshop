# AI Workshop - OpenEdge ABL Project

Workshop project for AI-assisted OpenEdge ABL development (OpenEdge 12.8, GUI), based on the ProjectGengar Step-16 branch.

## Contents

- `src/business/` - Business entity layer: `CustomerEntity.cls`, `EntityFactory.cls` and the `CustomerDataset.i` ProDataSet definition
- `src/CustomerWin.w`, `src/ItemWin.w` - GUI windows built on the business entities
- `doc/business-entity-pattern.md` - Explanation of the business entity pattern used
- `dump/sports2000-schema.txt` - Summary of the sports2000 database schema
- `.windsurf/` - Windsurf rules and workflows used during the workshop
- `openedge-project.json`, `build.xml` - Project and PCT build configuration

## Getting started

1. Set `DLC` to your OpenEdge 12.8 installation.
2. Create the sports2000 database with `ant db` (uses PCT).
3. Open the folder in VS Code with the OpenEdge ABL extension; the database connection `sp2k` is defined in `openedge-project.json`.
