# Hand-back, parcel T-I (R2-I-arcs-rothberger)

## Records (staging/theory/sat-I/theorems/)

- [0] `arc-connected-rothberger-weak-hausdorff-implies-subsingleton`: arc-connected, rothberger, weak-hausdorff
  imply subsingleton. Lean: `TopologyByExample.SatI.subsingleton_of_rothberger` (instances for arc-connected and
  weak Hausdorff, explicit `Wins .point .one .sequence X`).
- [3] (with [4]-[7]) `arc-connected-locally-countable-implies-subsingleton`: arc-connected, locally-countable
  imply subsingleton. Lean: `TopologyByExample.SatI.subsingleton_of_locallyCountable`. The conclusion is
  `subsingleton` (as in the library's other records) rather than the triage's `~nondegenerate`; the
  corollaries chain either way.

## Already in the library

- [1] `embedded-arc-connected-implies-t1` exists: no record added.
- [4]-[7] are corollaries (triage `needs_own_record: false`, via simply-connected / finite, countable,
  abelian homeomorphism group of a subsingleton, and not-subsingleton-implies-nondegenerate): no records.
- Used `WeakHausdorffSpace.isClosedMap` and `CoverGames.not_rothberger_on` from the library; the
  closed-subspace heredity of Rothberger was not needed (the obstruction is run directly on X).

## Differences from the results file

None in substance. The proof of [0] applies the length-5 obstruction to X via a function equal to 5t on the
closed arc (no separate heredity lemma). [3] needs only one point with a countable neighbourhood.

## Resisted / integrator

Nothing unfinished. Nothing to do in shared files. No classical sources were checked, so no `references`.

## Files

- lean/TopologyByExample/Wip/SatI.lean
- staging/theory/sat-I/theorems/arc-connected-rothberger-weak-hausdorff-implies-subsingleton.md
- staging/theory/sat-I/theorems/arc-connected-locally-countable-implies-subsingleton.md
- notes/sat-sampling/batch-1/handbacks/I.md
