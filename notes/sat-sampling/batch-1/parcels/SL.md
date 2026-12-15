# Parcel SL: new spaces of `R2-L-weak-separation`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `SL` (Lean in `lean/TopologyByExample/Wip/SatSL*.lean`, one
module per space; spaces staged under `staging/spaces/<id>/` with `uv run tools/new_space.py <id> --name "…" --book ''`,
then `--check`; never `--promote`). Also read `content/README.md` ("Spaces", "Values", "Partial space profiles",
"Adding a space"), `staging/README.md`, and one recently added space of similar kind with its Lean as a model
(for example `content/spaces/hofmann-lawson-space/` or a space the results file compares with).

Each space below was constructed in `notes/sat-sampling/results/R2-L-weak-separation.md` (the `.check.md` wins where they differ)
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

- **`two-ended-quadrant`** (ledger `R2-L-weak-separation#0`; L "Q" (line 60)): Q: the quadrant [0,inf)^2 with two ends c (x->inf) and r (y->inf)
  - Q: the quadrant [0,inf)^2 with two ends c (x -> inf) and r (y -> inf).
  - witnessed literals: acyclic, ~closed-retracts, contractible, embedded-arc-connected, finitely-generated-homology, first-countable, ~k1-hausdorff, ~k2-hausdorff, ~kc-space, ~kc-square, locally-hausdorff, path-connected, rationally-acyclic, semi-hausdorff, semiregular, sober, t1, ~unique-sequential-limits, weakly-locally-contractible, weakly-locally-simply-connected
- **`walled-two-ended-quadrant`** (ledger `R2-L-weak-separation#1`; L "W" (line 102)): W: the walled quadrant (ends c and r whose neighbourhoods avoid thick vertical, resp. horizontal, walls)
  - W: the walled quadrant (ends c and r whose neighbourhoods avoid thick vertical, resp. horizontal, walls).
  - witnessed literals: closed-retracts, ~k1-hausdorff, ~k2-hausdorff, ~kc-space, ~kc-square, ~path-connected, semi-hausdorff, semiregular, t1, ~unique-sequential-limits
- **`spine-of-two-ended-quadrants`** (ledger `R2-L-weak-separation#7`; L "Z" (line 131)): Z: copies Q_k of the two-ended quadrant attached at 1/k to [0,1], shrinking to 0
  - Z: copies Q_k of the two-ended quadrant attached at 1/k to [0,1], shrinking to 0.
  - witnessed literals: embedded-arc-connected, ~locally-hausdorff, semi-hausdorff, ~unique-sequential-limits
- **`one-point-compactification(product(l2, cocountable-hedgehog-omega-one))`** (ledger `R2-L-weak-separation#8`; ): one-point compactification of l^2 x (cocountable hedgehog with omega_1 spines)
  - 
  - witnessed literals: arc-connected, compact, k2-hausdorff, ~kc-space, locally-arc-connected, locally-path-connected, path-connected, ~t2, unique-sequential-limits
- **`cocountable-column-space`** (ledger `R2-L-weak-separation#11`; L "Y" (line 149)): Y: uncountable cocountable F with an isolated column converging to each point
  - Y: an uncountable cocountable space F with an isolated column converging to each point.
  - witnessed literals: ~closed-retracts, ~countable-tightness, kc-space, kc-square, semiregular, ~sober, t1, unique-sequential-limits, weak-hausdorff
- **`psi-two-limit`** (ledger `R2-L-weak-separation#13`; L "Psi_2" (line 283)): Psi_2: two-limit Psi-type space (columns and rows with private points and own limits, plus limits c, r)
  - Psi_2: columns and rows with private points and own limits, plus limits c and r.
  - witnessed literals: ~cgwh, ~closed-retracts, core-compact, locally-compact, semi-hausdorff, ~unique-sequential-limits, ~weak-hausdorff
- **`upper-topology-lex-direct-sum-omega-one-z`** (ledger `R2-L-weak-separation#22`; L "Indiscrete products and two small examples" (line 214)): upper topology on an ordered group in which countable sets are bounded below (lex-ordered direct sum of omega_1 copies of Z)
  - Upper topology on the lexicographically ordered direct sum of omega_1 copies of Z (countable sets are bounded below).
  - witnessed literals: ~compact, countably-compact, countably-metacompact, open-orbits, ~r0, sequentially-compact
- **`sum-of-indiscrete-spaces-of-all-finite-sizes`** (ledger `R2-L-weak-separation#23`; L (line 214)): disjoint sum of indiscrete spaces of sizes 1, 2, 3, ...
  - Disjoint sum of indiscrete spaces of sizes 1, 2, 3, ... (countable sum).
  - witnessed literals: ~finitely-many-orbits, open-orbits, ~t1

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
