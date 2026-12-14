# Parcel SF: new spaces of `F-compact-open-basis`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `SF` (Lean in `lean/TopologyByExample/Wip/SatSF*.lean`, one
module per space; spaces staged under `staging/spaces/<id>/` with `uv run tools/new_space.py <id> --name "…" --book ''`,
then `--check`; never `--promote`). Also read `content/README.md` ("Spaces", "Values", "Partial space profiles",
"Adding a space"), `staging/README.md`, and one recently added space of similar kind with its Lean as a model
(for example `content/spaces/hofmann-lawson-space/` or a space the results file compares with).

Each space below was constructed in `notes/sat-sampling/results/F-compact-open-basis.md` (the `.check.md` wins where they differ)
to witness a combination of properties. For each: define it in Lean (reusing library constructions — subtypes,
quotients, products, existing spaces — wherever the definition allows), prove the **witnessed literals** listed,
and stage the space with a value file for each literal our theorems do not derive from the others (`~p` = not p).
A partial profile is the goal: do not chase other properties. Do the spaces in order of ease and hand back
unfinished ones as clearly marked Wip with a note of where they stand; a space whose definition is in Lean with
only some literals proved is still worth staging with those values. If a space turns out to be homeomorphic to a
recorded one, or to be an operator expression over recorded spaces, do not add it: say so. Before staging, check
`content/spaces/` for an existing record of the same space under another name. The description on the space's
page is written to `content/STYLE.md`: what the space is, in our own words, nothing about the experiment, and no
claim that it is new.

Theorems staged by this batch (`staging/theory/sat-*/theorems/`, Lean in `lean/TopologyByExample/Wip/Sat*.lean`)
may be imported and used.

- **`scott-power-set-omega-one`** (ledger `F-compact-open-basis#10`; F section A, "Space A5" (line 46)): The power set of omega_1 with its Scott topology.
  - The power set of omega_1 with the Scott topology of inclusion (recorded power-nat-scott is P(omega); omega-one-succ-scott is omega_1+1).
  - witnessed literals: b-space, c-space, compact, compact-open-basis, connected, ~radial, sober, t0, ~t1
- **`cantor-set-cofinite-arcs-x2`** (ledger `F-compact-open-basis#11`; F section B, "Space B1" (line 65)): Cantor set with a cofinite arc of size continuum attached across each dyadic gap (X2).
  - Cantor set with a cofinite-topology arc of size c attached across each dyadic gap (called X2 in the note).
  - witnessed literals: arc-connected, ~basically-disconnected, compact, compact-open-basis, connected, ~f-space, locally-arc-connected, locally-path-connected, path-connected, second-category, sigma-connected, t0, ~t1, ~zero-set-f-space
- **`stone-cech-naturals-cofinite-arcs-x4`** (ledger `F-compact-open-basis#14`; F section C, "Space C2" (line 113)): beta N with a cofinite arc of size continuum attached between every pair of points (X4).
  - beta N with a cofinite arc of size c attached between every pair of points (X4 in the note).
  - witnessed literals: arc-connected, compact, compact-open-basis, connected, ~countable-tightness, f-space, ~frechet-urysohn, locally-arc-connected, locally-path-connected, path-connected, ~radial, ~sequential, t0, ~t1

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
