# Parcel SA: new spaces of `A-cech-hemicompact`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `SA` (Lean in `lean/TopologyByExample/Wip/SatSA*.lean`, one
module per space; spaces staged under `staging/spaces/<id>/` with `uv run tools/new_space.py <id> --name "…" --book ''`,
then `--check`; never `--promote`). Also read `content/README.md` ("Spaces", "Values", "Partial space profiles",
"Adding a space"), `staging/README.md`, and one recently added space of similar kind with its Lean as a model
(for example `content/spaces/hofmann-lawson-space/` or a space the results file compares with).

Each space below was constructed in `notes/sat-sampling/results/A-cech-hemicompact.md` (the `.check.md` wins where they differ)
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

- **`countable-wedge-omega-one-plus-one`** (ledger `A-cech-hemicompact#6`; A "Settled lines" 5b (line 109)): Countable wedge of [0, ω_1] at ω_1 (quotient of ω × [0, ω_1] collapsing ω × {ω_1}).
  - Countable wedge of copies of [0, omega_1] glued at omega_1 (quotient of omega x [0, omega_1] collapsing omega x {omega_1}); `wedge` is binary, so not an operator expression.
  - witnessed literals: ~cech-complete, ~compact, ~core-compact, ~countable-tightness, ~countably-compact, ~first-countable, ~frechet-urysohn, hemicompact, k-omega-1-space, k-omega-3-space, ~limit-point-compact, lindelof, ~locally-compact, ~locally-relatively-compact, normal, paracompact, ~proximal, ~pseudocompact, regular, scattered, ~separable, ~sequential, ~sigma-locally-compact, ~strongly-kc, t2, ~w-space, ~weakly-locally-compact, well-based, zero-dimensional

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
