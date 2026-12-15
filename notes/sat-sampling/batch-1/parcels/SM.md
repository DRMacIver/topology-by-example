# Parcel SM: new spaces of `R2-M-strongly-connected`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `SM` (Lean in `lean/TopologyByExample/Wip/SatSM*.lean`, one
module per space; spaces staged under `staging/spaces/<id>/` with `uv run tools/new_space.py <id> --name "…" --book ''`,
then `--check`; never `--promote`). Also read `content/README.md` ("Spaces", "Values", "Partial space profiles",
"Adding a space"), `staging/README.md`, and one recently added space of similar kind with its Lean as a model
(for example `content/spaces/hofmann-lawson-space/` or a space the results file compares with).

Each space below was constructed in `notes/sat-sampling/results/R2-M-strongly-connected.md` (the `.check.md` wins where they differ)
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

- **`khalimsky-hedgehog-omega-one`** (ledger `R2-M-strongly-connected#1`; M section 1b (line 71)): Khalimsky hedgehog H_{omega_1}: aleph_1 Khalimsky rays joined at a point c whose neighbourhoods contain a tail of every ray (tails chosen independently)
  - H_{omega_1}: aleph_1 Khalimsky rays joined at a point c whose neighbourhoods contain a tail of every ray.
  - witnessed literals: ~countable-chain-condition, hereditarily-paracompact, ~lindelof, ~markov-menger, ~menger, paracompact, ~separable, ~sigma-relatively-compact, ~strategically-menger, strongly-connected, ~strongly-paracompact, t0, ~t1
- **`khalimsky-baire-tree`** (ledger `R2-M-strongly-connected#2`; M section 1c (line 103)): Khalimsky Baire tree T_B: Khalimsky graph space of a degree-3 tree coding omega^{<omega}, with the Baire space of branches attached (branch neighbourhoods = cone above x|n plus cylinder)
  - T_B: Khalimsky graph space of a degree-3 tree coding omega^{<omega} with the Baire space of branches attached.
  - witnessed literals: lindelof, ~markov-menger, ~menger, paracompact, ~sigma-relatively-compact, ~strategically-menger, strongly-connected, strongly-paracompact, t0, ~t1
- **`beta-n-with-open-point-over-two-ultrafilters`** (ledger `R2-M-strongly-connected#10`; M section 7 (line 216/227)): beta N with an added open point r lying in every neighbourhood of two free ultrafilters p, q
  - beta N with an added open point r lying in every neighbourhood of two free ultrafilters p, q.
  - witnessed literals: compact, f-space, t0, ~t1, ~zero-set-f-space

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
