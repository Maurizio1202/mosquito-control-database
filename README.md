# DeZanzara – Mosquito Control Database

Relational database, designed from scratch and implemented in **PostgreSQL**, to manage the public-health emergency caused by mosquito infestations. It helps public authorities plan and coordinate urban disinfestation campaigns: infested zones and streets, interventions, staff and volunteers, vehicles, mosquito species and the diseases they carry.

Developed for the *Databases* course (BSc in Computer Engineering, University of Salerno, 2024).

---

## Design process

The project follows the classic database design methodology:

1. **Requirements analysis** of the mosquito-control domain.
2. **Conceptual design** – Entity-Relationship diagram, first with and then without design patterns.
3. **Restructuring** of the E-R schema (removal of generalizations and redundancies).
4. **Logical design** – translation into the relational schema.
5. **Implementation** in PostgreSQL with constraints, triggers, sample data, queries and views.

| E-R diagram | Logical schema |
|---|---|
| ![E-R diagram](diagrams/er-diagram.png) | ![Logical schema](diagrams/logical-schema.png) |

## What the database models

- **Territory** – provinces, municipal and regional authorities, zones, neighborhoods and streets with their infestation status.
- **Campaigns and interventions** – disinfestation campaigns, the interventions they include, their dates and status.
- **People** – participants (employees and volunteers), phone numbers, assignments to interventions.
- **Resources** – vehicles and their features, vehicle usage per intervention.
- **Biology** – mosquito species, geographic distribution, diseases they carry and their symptoms.

28 tables, 19 triggers and 3 views.

## Implementation highlights

- **Triggers** that enforce business rules the schema alone cannot express: Italian tax-code (*codice fiscale*) format checks, start dates not later than end dates for zones, interventions and campaigns, automatic updates of participant counts and of zone, intervention and campaign status, and **minimum-cardinality constraints** from the E-R schema.
- **Deferrable foreign keys**, so mutually dependent data can be inserted in a single transaction.
- **Analytical queries**, e.g. campaign summaries (participants, interventions, species involved), the campaign with the fewest participants, interventions using more than one vehicle, species found in several campaigns.
- **Views** on mosquitoes, streets and campaign participants.

## Repository structure

```text
sql/
├── 01_schema.sql             # Tables, domains and constraints
├── 02_triggers.sql           # Trigger functions and triggers
├── 03_sample_data.sql        # Sample data (fictional)
└── 04_queries_and_views.sql  # Queries and views
diagrams/
├── er-diagram.png                 # E-R diagram
├── er-diagram-without-patterns.png
├── er-diagram-restructured.png    # Restructured E-R diagram
└── logical-schema.png             # Relational schema
```

## Running it

Tested with PostgreSQL 16. Run the scripts in order on an empty database; the sample data must be loaded in a single transaction (`-1`) because the foreign keys are deferred:

```bash
createdb dezanzara
psql -d dezanzara -f sql/01_schema.sql
psql -d dezanzara -f sql/02_triggers.sql
psql -d dezanzara -1 -f sql/03_sample_data.sql
psql -d dezanzara -f sql/04_queries_and_views.sql
```

> Table names, comments and sample data are in Italian. All people and data in the sample dataset are fictional.

Original repository: [robertovollono/base_di_dati_gruppo_30](https://github.com/robertovollono/base_di_dati_gruppo_30) (private).
