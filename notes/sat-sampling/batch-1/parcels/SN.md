# Parcel SN: new spaces of `R2-N-tightness-networks`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `SN` (Lean in `lean/TopologyByExample/Wip/SatSN*.lean`, one
module per space; spaces staged under `staging/spaces/<id>/` with `uv run tools/new_space.py <id> --name "…" --book ''`,
then `--check`; never `--promote`). Also read `content/README.md` ("Spaces", "Values", "Partial space profiles",
"Adding a space"), `staging/README.md`, and one recently added space of similar kind with its Lean as a model
(for example `content/spaces/hofmann-lawson-space/` or a space the results file compares with).

Each space below was constructed in `notes/sat-sampling/results/R2-N-tightness-networks.md` (the `.check.md` wins where they differ)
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

- **`countable-dense-extension-bing-example-h`** (ledger `R2-N-tightness-networks#0`; N section N1a (line 13)): Countable dense extension X(Z) of bing-example-h: Z plus a countable set D of isolated points, open sets V u E with E cofinite in D when V is nonempty
  - X(Z): bing-example-h Z plus a countable set D of isolated points, open sets V u E with E cofinite in D when V is nonempty.
  - witnessed literals: ~anticompact, ~countable-dense-homogeneous, countable-pi-weight, ~countable-tightness, gdelta-space, has-nontrivial-convergent-sequence, ~k1-hausdorff, ~k2-hausdorff, ~kc-space, separable, t1, ~t2
- **`long-rational-ray`** (ledger `R2-N-tightness-networks#10`; N section N4b (line 169)): Long rational ray: omega_1 x ([0,1) cap Q) in the lexicographic order topology
  - omega_1 x ([0,1) cap Q) in the lexicographic order topology.
  - witnessed literals: finitely-many-orbits, first-countable, homogeneous, linearly-orderable, locally-countable, open-orbits, ~paracompact, ~sigma-locally-finite-network, t2
- **`khalimsky-fan`** (ledger `R2-N-tightness-networks#19`; N section N9 (line 302)): Khalimsky fan: countably many Khalimsky rays converging to a common point, sequential-fan neighbourhoods
  - Countably many Khalimsky rays converging to a common point, with sequential-fan neighbourhoods.
  - witnessed literals: ~compact-open-basis, countable, ~first-countable, locally-path-connected, scattered, t0, ~t1, ~well-based
- **`poincare-homology-sphere-minus-open-ball`** (ledger `R2-N-tightness-networks#20`; N section N10a (line 334)): Poincare homology sphere minus an open ball (pi_1 the binary icosahedral group, order 120)
  - Poincare homology sphere minus an open ball (pi_1 the binary icosahedral group).
  - witnessed literals: acyclic, finite-fundamental-group, ~simply-connected
- **`infinite-real-projective-space`** (ledger `R2-N-tightness-networks#21`; N section N10b (line 348)): Infinite real projective space RP^infinity
  - RP^infinity.
  - witnessed literals: ~acyclic, aspherical, cardinality-c, ~finitely-generated-homology, rationally-acyclic
- **`product(infinite-real-projective-space, indiscrete-supercontinuum)`** (ledger `R2-N-tightness-networks#22`; ): RP^infinity x an indiscrete space of cardinality 2^c
  - 
  - witnessed literals: ~acyclic, aspherical, ~cardinality-c, ~finitely-generated-homology, rationally-acyclic
- **`countable-wedge-moore-spaces-z2-2`** (ledger `R2-N-tightness-networks#23`; N section N10c (line 359)): Countable CW wedge of Moore spaces M(Z/2,2)
  - Countable CW wedge of Moore spaces M(Z/2,2) = S^2 u_2 e^3.
  - witnessed literals: ~aspherical, ~finitely-generated-homology, rationally-acyclic, simply-connected, trivial-first-homology

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
