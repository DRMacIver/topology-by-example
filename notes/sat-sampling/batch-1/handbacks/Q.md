# Hand-back, parcel T-Q (core-compact spaces with normality or refinement properties)

All four implications are formalised, staged and checked.

## Records (staging/theory/sat-Q/theorems/), each `kind: implication`, `status: lean`

| record id | hypotheses -> conclusion | declaration (namespace `TopologyByExample.SatQ`) |
|---|---|---|
| completely-normal-core-compact-implies-weakly-locally-compact | completely-normal, core-compact -> weakly-locally-compact | `weaklyLocallyCompact_of_completelyNormal` |
| core-compact-shrinking-implies-locally-relatively-compact | core-compact, shrinking -> locally-relatively-compact | `locallyRelativelyCompact_of_shrinking` |
| core-compact-paracompact-implies-locally-relatively-compact | core-compact, paracompact -> locally-relatively-compact | `locallyRelativelyCompact_of_paracompact` |
| core-compact-hereditarily-paracompact-implies-locally-compact | core-compact, hereditarily-paracompact -> locally-compact | `locallyCompact_of_hereditarilyParacompact` |

All hypotheses are class instances (declarations take only instance binders). Lean file:
`lean/TopologyByExample/Wip/SatQ.lean` (builds with no errors or warnings, no sorry; axioms propext,
Classical.choice, Quot.sound). Shared machinery: `exists_finset_of_wayBelowOpen`, `isCompact_of_wayBelowOpen`
(Lemma A), `wayBelowOpen_finset_iUnion`, `exists_compact_nhds_of_paracompact` (the relative paracompact
argument inside an open subspace, used for both the paracompact and hereditary cases),
`specializes_total`, `exists_open_closure_subset`, `isCompact_union_of_wayBelowOpen`,
`exists_compact_nhds_aux`.

## No record for fully T4

Results-file index [4] (core-compact + fully T4 => locally relatively compact) is the chain
`fully-t4-implies-paracompact` (already recorded) followed by the paracompact record above; per the triage
it needs no record of its own. The direct double point-star proof was not formalised.

## Already in the library
Nothing stated these. Used: `CoreCompactSpace`, `WayBelowOpen`, `WayBelowOpen.mono`, `wayBelowOpen_biUnion`
(DomainTheoryCore), `locallyRelativelyCompactSpace_iff_closed`, Mathlib's `ParacompactSpace`,
`CompletelyNormalSpace`, `WeaklyLocallyCompactSpace`.

## Differences from the results file
- Proof of the completely normal theorem is organised as in the results file but with the extra compact set
  `T` ({m}, or empty when every open neighbourhood of a contains its closure) kept abstract, so both cases
  share one compactness lemma. Nothing false found, no extra hypotheses needed.
- The paracompact case is proved for an arbitrary open subspace that is paracompact (giving the closed
  compact neighbourhood in the subspace), and both the absolute and hereditary versions derive from it.
- No `references` fields were added (nothing checked in a reference copy; the results file cites none).

## Resisted / unfinished
Nothing.

## Integrator actions
- Copy the four theorem records to `content/theorems/` and import `TopologyByExample.Wip.SatQ` (or move its
  contents into a Theorems module); run the generators.
- The theorem [1] statement of the results file (completely normal) is not subsumed by any recorded result;
  the shrinking/paracompact records may let some existing space values be derived.

## Scratch check
The real generator (`gen_content_check.py` on a scratch copy of `content/` plus the four records) was started
several times but was still running after many minutes (the machine was heavily loaded by parallel workers), so
I killed it and did the cut-down check instead: a scratch module importing `TopologyByExample.Wip.SatQ` with
one `example` per record in the generator's shape (all hypotheses as instance binders, conclusion the class
expression). All four compile. The scratch files were deleted. The integrator's normal generator run is the
full check.

## Files created
- `lean/TopologyByExample/Wip/SatQ.lean`
- `staging/theory/sat-Q/theorems/` (four records above)
- `notes/sat-sampling/batch-1/handbacks/Q.md`
