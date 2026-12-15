# Hand-back, parcel T-L (R2-L-weak-separation)

## Records (staging/theory/sat-L/theorems/)
- `one-point-compactification-k2-hausdorff.md`: transfer `[~arg1.t2, result.k2-hausdorff]`, `TopologyByExample.SatL.kTwoHausdorff_onePoint`
  (new, `lean/TopologyByExample/Wip/SatL.lean`). Needs no local compactness; proof as in the results file with the
  `int N` completion noted in the check file.
- `one-point-compactification-kc-space-of-compactly-generated.md`: transfer `[~arg1.k2-space, ~arg1.kc-space, result.kc-space]`,
  existing declaration `TopologyByExample.kcSpace_onePoint_of_compactlyGeneratedSpace` (OnePointCompactlyGenerated.lean), which had
  no record. This is the general form of the KC claim for H* (ℓ² is a k-space; Hausdorff implies KC).

## Already in the library
- US of X*: `one-point-compactification-kc-implies-unique-sequential-limits` plus `t2 => kc` already give it for Hausdorff X; no record added.
- KC for first-countable / sequential X already recorded.

## Differences from the results file
None; the file's lemma is correct for our `KTwoHausdorff` (universe: test spaces K : Type u with X : Type u).

## Integrator
Move `SatL.lean` into the library (or the declaration to a Theorems file) and promote the two records to `content/theorems/`;
regenerate `Generated/ContentCheck`. The KC record's Lean needs no change. No new references (no source checked).
Scratch check done (generated example blocks for both records built in a small scratch module; axioms standard); scratch files deleted.
No `sorry`, no warnings in SatL.

## Files
lean/TopologyByExample/Wip/SatL.lean; staging/theory/sat-L/theorems/{one-point-compactification-k2-hausdorff,one-point-compactification-kc-space-of-compactly-generated}.md; this file.
