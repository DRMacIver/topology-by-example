# Hand-back, parcel T-H (homotopy/homology theorems)

All eight results-file items are formalised. Six records stage them (items 8 and 20 are corollaries).

## Records (staging/theory/sat-H/theorems/), each `kind: implication`, `status: lean`

| record id | hypotheses -> conclusion | declaration (namespace `TopologyByExample.SatH`) | covers |
|---|---|---|---|
| rationally-acyclic-implies-path-connected | rationally-acyclic -> path-connected | `pathPreconnected_of_rationallyAcyclic` | 0 |
| finitely-generated-homology-implies-open-components | finitely-generated-homology -> open-components | `openComponents_of_finitelyGeneratedHomology` | 7 (and 8) |
| basically-disconnected-connected-implies-strongly-connected | basically-disconnected, connected -> strongly-connected | `stronglyConnected_of_basicallyDisconnected` | 11 |
| f-space-path-connected-implies-strongly-connected | f-space, path-connected -> strongly-connected | `stronglyConnected_of_fSpace` | 12 |
| unique-sequential-limits-cardinality-less-than-c-implies-totally-path-disconnected | cardinality-less-than-c, unique-sequential-limits -> totally-path-disconnected | `totallyPathDisconnectedSpace_of_uniqueSequentialLimits_of_mk_lt_continuum` | 21 (and 20) |
| weak-hausdorff-cardinality-less-than-c-implies-totally-path-disconnected | cardinality-less-than-c, weak-hausdorff -> totally-path-disconnected | `totallyPathDisconnectedSpace_of_weakHausdorff_of_mk_lt_continuum` | 22 |

No separate records for items 8 and 20, per the triage: 8 follows from the record for 7 and the recorded
`open-components-implies-connected-quasicomponents`; 20 follows from the record for 21 and the recorded
`k2-hausdorff-implies-unique-sequential-limits`. Item 0's "kills" statements (not sigma-connected, not
open-path-components) follow through the recorded `path-connected-implies-sigma-connected` and
`path-connected-implies-open-path-components`; "acyclic" through `acyclic-implies-rationally-acyclic`.

Lean files: `lean/TopologyByExample/Wip/SatH.lean` (items 0, 7, 11, 12) and `SatHPaths.lean` (items 21, 22;
with the general lemmas `exists_injective_unitInterval`, `exists_injective_of_isClosed_coincidence`,
`exists_injective_of_weakHausdorff`). Both build with no errors, warnings or sorry.

## Homology definitions
Item 0 is by definition with the library's classes (`RationallyAcyclicSpace` carries `PathConnectedSpace`), so
the record is trivial; its prose still gives the homological reading. Item 7 uses the existing
`singularHomologyZeroEquivFinsupp` (H_0 is free on `ZerothHomotopy`) and `Module.finite_finsupp_self_iff`.

## Already in the library
`rationallyAcyclic_connected` exists (conclusion connected only). The US proof of item 21 is the existing
argument of `totallyPathDisconnectedSpace_of_biconnectedSpace_of_uniqueSequentialLimitsSpace` (copied: its
pieces are inline and not reusable), cut after the Hausdorff quotient; the finish is Urysohn plus the
intermediate value theorem instead of biconnectedness.

## Differences from the results file
- Item 12: I choose t* as the largest point of the closed set {s <= a} (compact) and only use s(t*) <= a,
  not s(t*) = a; the oscillating cozero sets are given by the explicit continuous function
  m*sin(1/m), m = max(u-a, 0), evaluated at u = a + 1/r with sin r = +-1, instead of intervals (c_n).
- Item 22: as in the results file, with the closed-map and closed-point facts taken from the existing
  `WeakHausdorffSpace.isClosedMap`/`isClosed_range`.
- No false statements and no extra hypotheses were found. No `references` fields added (none checked).

## Integrator
Nothing in shared files. The six records go to `content/theorems/`, the Lean to the library from `Wip/`.

## Files
- lean/TopologyByExample/Wip/SatH.lean, lean/TopologyByExample/Wip/SatHPaths.lean
- staging/theory/sat-H/theorems/ (six records)
- notes/sat-sampling/batch-1/handbacks/H.md

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
