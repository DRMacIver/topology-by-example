# Hand-back, parcel T-P (compact open bases, KC and k2-Hausdorff)

All three results are formalised, staged and build with no errors, warnings or sorry; axioms are propext,
Classical.choice, Quot.sound only.

## Records (staging/theory/sat-P/theorems/)

| record id | kind | statement | declaration (namespace `TopologyByExample.SatP`) |
|---|---|---|---|
| compact-open-basis-kc-space-implies-t2 | implication, lean | compact-open-basis, kc-space -> t2 | `t2_of_kc_prespectral` |
| kc-space-locally-compact-implies-t2 | implication, lean | kc-space, locally-compact -> t2 | `t2_of_kc_locallyCompact` |
| k2-hausdorff-compact-open-basis-one-point-removed-hausdorff | general, lean | k2-Hausdorff, compact open basis, X \ {p} Hausdorff for some p => Hausdorff | `t2_of_kTwoHausdorff_prespectral` |

Lean file: `lean/TopologyByExample/Wip/SatP.lean`. Besides the three results it holds
`locallyCompact_of_prespectral` (the private fact from DomainTheorySeedValues, copied) and the general
lemma `not_kTwoHausdorff_of_depth` (the depth construction, Lemma 2.3 in the repaired reading of the check
file: C a compact Hausdorff neighbourhood of q missing p; O \ O' closed in X \ {p}), plus
`mem_of_mem_closure_of_isCompact`.

## Already in the library
Triage is right that records 1 and 2 follow from existing records
(`t1-well-filtered-coherent-locally-compact-implies-t2` with the kc implications, and
`compact-open-basis-implies-locally-compact`). I added direct records anyway because the proofs are one line
and give a better page; the integrator may drop them if redundancy is unwanted (nothing else depends on them).
Used from the library: `uniqueSequentialLimitsSpace_of_kcSpace`, `t1Space_of_uniqueSequentialLimitsSpace`,
`CompactTests.k2h_us`.

## Differences from the results file
- Record 3 is the check file's "extra claim" (cob + k2H + X \ {p} Hausdorff => Hausdorff), proved with the depth
  lemma exactly as the check file repairs it. The depth lemma is stated for a general filter base and is not
  recorded on its own (it has no recorded-property form).
- No reference fields (nothing checked in a reference copy). Nothing false found; no extra hypotheses.

## Resisted
Nothing. The main open question (cob + k2H => T2?) is not touched.

## Integrator actions
- Copy the three records to `content/theorems/`; import `TopologyByExample.Wip.SatP` (or move its contents to
  a Theorems/ module); run the generators.
- The implication records' generated checks were built on a scratch copy (see below).

## Verification note
The real generator on the full content copy was still running after many minutes (machine contended by other
parcels), so I killed it and built hand-written equivalents of the generated checks instead (same shape the
generator emits for class-hypothesis implications: instance binders `[TopologyByExample.KCSpace X]
[LocallyCompactSpace X]` and `[PrespectralSpace X] [TopologyByExample.KCSpace X]`, conclusion `T2Space X`;
`noncomputable example := @...t2_of_kTwoHausdorff_prespectral` for the general record). They compile.
`lake build TopologyByExample.Wip.SatP`: clean, no warnings. Scratch files removed.

## Files
- lean/TopologyByExample/Wip/SatP.lean
- staging/theory/sat-P/theorems/{kc-space-locally-compact-implies-t2,compact-open-basis-kc-space-implies-t2,k2-hausdorff-compact-open-basis-one-point-removed-hausdorff}.md
- notes/sat-sampling/batch-1/handbacks/P.md
