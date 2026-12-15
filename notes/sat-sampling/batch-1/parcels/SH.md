# Parcel SH: new spaces of `H-homotopy`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `SH` (Lean in `lean/TopologyByExample/Wip/SatSH*.lean`, one
module per space; spaces staged under `staging/spaces/<id>/` with `uv run tools/new_space.py <id> --name "…" --book ''`,
then `--check`; never `--promote`). Also read `content/README.md` ("Spaces", "Values", "Partial space profiles",
"Adding a space"), `staging/README.md`, and one recently added space of similar kind with its Lean as a model
(for example `content/spaces/hofmann-lawson-space/` or a space the results file compares with).

Each space below was constructed in `notes/sat-sampling/results/H-homotopy.md` (the `.check.md` wins where they differ)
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

- **`countable-wedge-real-projective-planes`** (ledger `H-homotopy#1`; H section 2 (line 40)): Countable CW wedge of real projective planes
  - Countable CW wedge of real projective planes (W_infty).
  - witnessed literals: ~acyclic, arc-connected, ~aspherical, cardinality-c, ~finite-fundamental-group, ~finitely-generated-homology, k2-space, path-connected, rationally-acyclic, ~simply-connected, ~torsion-free-homology, ~trivial-first-homology
- **`wedge-two-acyclic-icosahedral-complexes`** (ledger `H-homotopy#2`; H section 3 (line 55)): Wedge of two copies of the acyclic presentation 2-complex of the binary icosahedral group (punctured Poincare sphere)
  - Wedge K v K of two copies of an acyclic 2-complex whose pi_1 is the binary icosahedral group (punctured Poincare sphere model).
  - witnessed literals: acyclic, ~contractible, ~finite-fundamental-group, finitely-generated-homology, path-connected, rationally-acyclic, ~simply-connected, torsion-free-homology, trivial-first-homology
- **`mccord-six-point-two-sphere`** (ledger `H-homotopy#6`; H section 7 (line 144)): McCord's 6-point finite model of the 2-sphere (iterated non-Hausdorff suspension of S^0)
  - McCord's 6-point finite model of S^2 (iterated non-Hausdorff suspension of S^0).
  - witnessed literals: ~acyclic, ~arc-connected, ~aspherical, ~cardinality-c, cardinality-less-than-c, finitely-generated-homology, has-isolated-point, k2-space, ~k3-space, path-connected, simply-connected, ~t1, torsion-free-homology
- **`sum-of-euclidean-spaces`** (ledger `H-homotopy#10`; H section 10 (line 189)): Disjoint sum of R^n over n >= 1 (orbits separated by invariance of domain)
  - Disjoint sum of R^n over all n >= 1 (a countable sum; `sum` is binary).
  - witnessed literals: ~finitely-many-orbits, strongly-locally-homogeneous
- **`arrow-point-real-line`** (ledger `H-homotopy#13`; H section 13 (line 239)): Arrow-point real line: R plus points c^+, c^- with one-sided neighbourhoods; retracts by a homotopy onto R
  - R with two extra points c+ and c- having one-sided neighbourhoods (retracts by a homotopy onto R).
  - witnessed literals: compact-open-basis, contractible, ~has-isolated-point, path-connected, ~pseudocompact, simply-connected, ~strongly-connected, t0, ~t1

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
