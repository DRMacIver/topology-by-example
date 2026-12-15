# Parcel SK: new spaces of `R2-K-locally-metrizable`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `SK` (Lean in `lean/TopologyByExample/Wip/SatSK*.lean`, one
module per space; spaces staged under `staging/spaces/<id>/` with `uv run tools/new_space.py <id> --name "…" --book ''`,
then `--check`; never `--promote`). Also read `content/README.md` ("Spaces", "Values", "Partial space profiles",
"Adding a space"), `staging/README.md`, and one recently added space of similar kind with its Lean as a model
(for example `content/spaces/hofmann-lawson-space/` or a space the results file compares with).

Each space below was constructed in `notes/sat-sampling/results/R2-K-locally-metrizable.md` (the `.check.md` wins where they differ)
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

- **`line-with-doubled-rationals`** (ledger `R2-K-locally-metrizable#0`; K section 1 (line 51)): The line with doubled rationals X_Q = R + Q' (subspace of the everywhere doubled line): second countable, hemicompact, k_omega1, not symmetrizable (Baire argument), not countably metacompact.
  - X_Q = R + Q': the real line with each rational doubled (a subspace of everywhere-doubled-line).
  - witnessed literals: baire, ~collectionwise-hausdorff, countable-k-network, countable-network, countable-spread, ~countably-metacompact, ~countably-paracompact, ~developable, hemicompact, hereditarily-lindelof, hereditarily-separable, k-omega-1-space, lindelof, locally-compact, locally-metrizable, locally-one-euclidean, ~locally-relatively-compact, markov-menger, menger, ~metacompact, ~paracompact, second-countable, ~semimetrizable, sigma-compact, sigma-locally-compact, ~symmetrizable, t1, ~t2, ~weakly-infinite-dimensional, weakly-locally-compact
- **`rational-k-topology`** (ledger `R2-K-locally-metrizable#1`; K section 2 (line 128)): The rational K-topology R_Q (Euclidean opens minus sets of rationals): Hausdorff, second countable, locally metrizable, Q closed not G_delta.
  - R_Q: the real line with the Euclidean opens minus sets of rationals (k-topology with Q in place of {1/n}).
  - witnessed literals: baire, ~collectionwise-hausdorff, countable-k-network, countable-network, countable-spread, ~countably-metacompact, ~developable, ~gdelta-space, ~hemicompact, hereditarily-lindelof, hereditarily-separable, lindelof, ~locally-connected, locally-metrizable, ~locally-one-euclidean, ~regular, second-countable, ~semimetrizable, ~sigma-compact, ~symmetrizable, t2, ~weakly-infinite-dimensional, ~weakly-locally-compact
- **`omega-one-doubled-limits`** (ledger `R2-K-locally-metrizable#7`; K section 5(a) (line 261)): omega-one with every countable limit ordinal omega-fold doubled (doubled points have punctured interval neighbourhoods); not countably metacompact by a pressing-down argument.
  - omega_1 with every countable limit ordinal omega-fold doubled (doubled points have punctured interval neighbourhoods).
  - witnessed literals: ~collectionwise-hausdorff, ~countably-metacompact, ~countably-paracompact, ~finitely-many-orbits, locally-countable, locally-metrizable, locally-pseudometrizable, scattered, t1, ~t2, ~weakly-infinite-dimensional
- **`product(line-with-doubled-rationals, indiscrete-pair)`** (ledger `R2-K-locally-metrizable#8`; ): X_Q x two-point indiscrete space: no nonempty closed discrete sets, so CWH vacuously.
  - 
  - witnessed literals: collectionwise-hausdorff, ~countably-metacompact, ~locally-metrizable, locally-pseudometrizable

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
