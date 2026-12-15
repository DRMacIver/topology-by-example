# Parcel SI: new spaces of `R2-I-arcs-rothberger`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `SI` (Lean in `lean/TopologyByExample/Wip/SatSI*.lean`, one
module per space; spaces staged under `staging/spaces/<id>/` with `uv run tools/new_space.py <id> --name "…" --book ''`,
then `--check`; never `--promote`). Also read `content/README.md` ("Spaces", "Values", "Partial space profiles",
"Adding a space"), `staging/README.md`, and one recently added space of similar kind with its Lean as a model
(for example `content/spaces/hofmann-lawson-space/` or a space the results file compares with).

Each space below was constructed in `notes/sat-sampling/results/R2-I-arcs-rothberger.md` (the `.check.md` wins where they differ)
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

- **`infinite-simplex-weak-topology-a-infinity`** (ledger `R2-I-arcs-rothberger#2`; I section 1 (line 59)): A_infinity: the infinite simplex (weak topology) in which every neighbourhood of the n-th vertex contains all but finitely many points of the previous face.
  - A_infinity: the infinite simplex (weak topology) in which every neighbourhood of the n-th vertex contains all but finitely many points of the previous face.
  - witnessed literals: arc-connected, at-least-three-points, ~cgwh, ~compact, connected, embedded-arc-connected, ~embeds-in-w-group, ~extremally-disconnected, ~finite, ~first-countable, has-nontrivial-convergent-sequence, hemicompact, ~kc-space, lindelof, ~locally-hausdorff, menger, nondegenerate, path-connected, ~r1, ~regular, rothberger, separable, sigma-compact, strategically-rothberger, t1, ~t2, ~weak-hausdorff
- **`hilbert-space-countable-complement-topology`** (ledger `R2-I-arcs-rothberger#8`; I section 2 (line 149)): X_l: the Hilbert space l^2 whose nonempty open sets are the norm-open sets with countable complement.
  - X_l: the Hilbert space l^2 whose nonempty open sets are the norm-open sets with countable complement.
  - witnessed literals: arc-connected, ~embedded-arc-connected, ~hemicompact, hyperconnected, ~k-omega-1-space, locally-arc-connected, path-connected, rothberger, ~sigma-compact, ~sigma-locally-compact, strategically-rothberger, t1, ~t2, ~weakly-locally-compact
- **`interval-with-absorbing-tails-xq`** (ledger `R2-I-arcs-rothberger#9`; I section 6 (line 178)): X_q: [-1,1] where each m_n = 2*3^-n is made to absorb a right tail (p_n, p_n + delta) at p_n = 3^-n.
  - X_q: [-1,1] where each m_n = 2*3^-n absorbs a right tail (p_n, p_n + delta) at p_n = 3^-n.
  - witnessed literals: arc-connected, ~embedded-arc-connected, locally-arc-connected, ~locally-embedded-arc-connected, semi-hausdorff, t1, ~t2
- **`circle-half-plane-cluster-sequence`** (ledger `R2-I-arcs-rothberger#10`; I "The spaces Y_D(G) and Y_{D,z}(G)" (line 230)): Y_D(S^1): circle wedge half-plane, with a closed discrete sequence D in the half-plane carrying the cofinite cluster condition (open sets meeting D contain all but finitely many of D).
  - Y_D(S^1): the circle wedge a half-plane, with a closed discrete sequence D in the half-plane carrying the cofinite cluster condition.
  - witnessed literals: ~acyclic, ~bihomogeneous, ~cgwh, ~contractible, embedded-arc-connected, ~first-countable, ~k1-hausdorff, ~k2-hausdorff, ~kc-space, ~locally-hausdorff, ~r1, semiregular, ~simply-connected, ~sober, t1, ~t2, ~unique-path-class, ~weak-hausdorff
- **`circle-line-half-plane-cluster-sequence`** (ledger `R2-I-arcs-rothberger#11`; I (line 230)): Y_D(G_infinity): as Y_D(S^1) with the circle replaced by the line with a circle tangent at every integer.
  - Y_D(G_infinity): as Y_D(S^1) with the circle replaced by the line with a circle tangent at every integer.
  - witnessed literals: ~acyclic, ~bihomogeneous, ~cgwh, embedded-arc-connected, ~finitely-generated-homology, ~k1-hausdorff, ~k2-hausdorff, ~kc-space, ~locally-hausdorff, ~r1, semiregular, ~sober, t1, ~t2, ~weak-hausdorff
- **`circle-half-plane-cluster-sequence-with-segment-point`** (ledger `R2-I-arcs-rothberger#12`; I (line 230)): Y_{D,z}(S^1): Y_D(S^1) with in addition a point z of the half-plane whose neighbourhoods contain all but finitely many points of a boundary segment B.
  - Y_{D,z}(S^1): Y_D(S^1) with a point z of the half-plane whose neighbourhoods contain all but finitely many points of a boundary segment B.
  - witnessed literals: ~acyclic, ~bihomogeneous, ~cgwh, ~contractible, embedded-arc-connected, ~first-countable, ~gdelta-diagonal, ~gdelta-points, ~k1-hausdorff, ~k2-hausdorff, ~kc-space, ~locally-hausdorff, ~r1, ~simply-connected, ~sober, t1, ~t2, ~unique-path-class, ~weak-hausdorff

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
