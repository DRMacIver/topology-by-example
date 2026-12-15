# Hand-back, parcel T-K (locally metrizable: Baire category and developable spaces)

All five assigned results are formalised; three records suffice.

## Records (staging/theory/sat-K/theorems/), each `kind: implication`, `status: lean`

| record id | hypotheses -> conclusion | declaration (namespace `TopologyByExample.SatK`) | covers |
|---|---|---|---|
| locally-pseudometrizable-weakly-locally-compact-implies-baire | locally-pseudometrizable, weakly-locally-compact -> baire | `baireSpace_of_locallyPseudoMetrizable` | [3], and [4] (with recorded `locally-pseudometrizable-implies-first-countable` and `first-countable-hemicompact-implies-weakly-locally-compact`) |
| k-omega-1-space-locally-pseudometrizable-implies-baire | k-omega-1-space, locally-pseudometrizable -> baire | `baireSpace_of_kOmega` | [5] |
| collectionwise-normal-developable-implies-sigma-locally-finite-base | collectionwise-normal, developable -> sigma-locally-finite-base | `sigmaLocallyFiniteBase_of_developable` | [14], and [15] (with recorded `sigma-locally-finite-base-implies-sigma-locally-finite-k-network`) |

[4] and [15] get no record of their own, as in the triage (`follows_from`).

Lean: `lean/TopologyByExample/Wip/SatK.lean` (one file). Builds with no errors, warnings or sorry; axioms
propext, Classical.choice, Quot.sound only. Generator check: the three generated `example` blocks were
extracted from the real generator's shards into a small scratch module importing `SatK`; it builds.
Scratch files deleted.

Machinery: `LocallyRegularOn U` (a regularity condition stated inside X), `locallyRegularOn_of_regularSpace`,
`exists_locallyRegularOn`, `exists_step`, the general `baireSpace_of_locallyRegularOn` (weakly locally
compact + open locally regular neighbourhoods => Baire; no separation on X), `hemicompact_of_kOmega`
(R0 + k_{omega,1} => hemicompact via the Kolmogorov quotient; a slightly more general version of T-A's
`regular_omega_hemicompact`, with `isCompact_preimage_separationQuotient_mk` copied).

## Already in the library
- `sigmaDiscreteBase_of_development` and the instance `sigmaLocallyFiniteBase_of_sigmaDiscreteBase` (the
  triage's "missing sigma-discrete => sigma-locally-finite" exists as an instance, no record needed). Record 3
  only converts `Developable` to a `Development`, as `metrizable_of_collectionwise_developable` does.
- `first_hemi`, `omega_hemi`, `omega_quotient`, `LocallyPseudoMetrizableSpace.{firstCountable,r0}` used as is.

## Differences from the results file
- Lean proof of Theorem B uses nested open sets and compactness of K with the closed sets cl(V_n) (K need
  not be closed), rather than a cluster point of a sequence.
- Record 3's prose is Bing's argument as in the results file; the Lean proof goes through the existing
  discrete-closed-refinement route.
- No reference fields added (nothing checked in a reference copy). Nothing false found.

## Resisted / unfinished
Nothing.

## Integrator actions
Copy the three records to `content/theorems/`; import `TopologyByExample.Wip.SatK` (or move it into a
Theorems module); run the generators.

## Files
- lean/TopologyByExample/Wip/SatK.lean
- staging/theory/sat-K/theorems/ (the three records)
- notes/sat-sampling/batch-1/handbacks/K.md

This hand-back was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
