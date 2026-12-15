# Parcel SD: new spaces of `D-generalized-metric`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `SD` (Lean in `lean/TopologyByExample/Wip/SatSD*.lean`, one
module per space; spaces staged under `staging/spaces/<id>/` with `uv run tools/new_space.py <id> --name "…" --book ''`,
then `--check`; never `--promote`). Also read `content/README.md` ("Spaces", "Values", "Partial space profiles",
"Adding a space"), `staging/README.md`, and one recently added space of similar kind with its Lean as a model
(for example `content/spaces/hofmann-lawson-space/` or a space the results file compares with).

Each space below was constructed in `notes/sat-sampling/results/D-generalized-metric.md` (the `.check.md` wins where they differ)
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

- **`omega-times-omega-one-plus-infinity-point`** (ledger `D-generalized-metric#11`; D section 5 (F5, line 141)): Y = (omega x omega_1) with one point at infinity, the subspace (omega x omega_1) + {(omega,infinity)} of (omega+1) x A(omega_1)
  - Y = (omega x omega_1) with one point (omega, infinity) added: the subspace of (omega+1) x A(omega_1), A(omega_1) the one-point compactification of the discrete omega_1.
  - witnessed literals: completely-regular, ~core-compact, embeds-in-w-group, ~first-countable, frechet-urysohn, gdelta-diagonal, gdelta-points, hereditarily-paracompact, ~locally-compact, monotonically-normal, proximal, ~semimetrizable, ~separable, sequential, ~symmetrizable, t2, w-space, ~well-based

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
