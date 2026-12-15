# Parcel SQ: new spaces of `R2-Q-core-compact-normal`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `SQ` (Lean in `lean/TopologyByExample/Wip/SatSQ*.lean`, one
module per space; spaces staged under `staging/spaces/<id>/` with `uv run tools/new_space.py <id> --name "…" --book ''`,
then `--check`; never `--promote`). Also read `content/README.md` ("Spaces", "Values", "Partial space profiles",
"Adding a space"), `staging/README.md`, and one recently added space of similar kind with its Lean as a model
(for example `content/spaces/hofmann-lawson-space/` or a space the results file compares with).

Each space below was constructed in `notes/sat-sampling/results/R2-Q-core-compact-normal.md` (the `.check.md` wins where they differ)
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

- **`levelled-finite-set-hull-coded-cylinder`** (ledger `R2-Q-core-compact-normal#0`; Q "S1" (line 25)): Levelled finite-set hull X(H) of the coded cylinder space H: points H x (0,1) plus z_{G,t} (G finite nonempty, t in (0,1)); open sets W_f ∪ {z_{G,t}: (G,t) in 𝒢} with f lsc, 𝒢 down-closed, f > t on G. It is ultraconnected and core-compact, and (e, y) has no compact neighbourhood.
  - Levelled finite-set hull X(H) of the coded cylinder space H: points H x (0,1) plus z_{G,t} (G finite nonempty, t in (0,1)).
  - witnessed literals: collectionwise-normal, ~compact, ~completely-normal, core-compact, dim-at-most-one, finite-dimensional, ~fully-t4, ~hereditarily-paracompact, ~hyperconnected, ~locally-compact, ~locally-relatively-compact, normal, ~paracompact, pseudonormal, ~shrinking, strongly-collectionwise-normal, t0, ~t1, ultraconnected, weakly-infinite-dimensional, ~weakly-locally-compact

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
