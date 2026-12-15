# Hand-back, parcel T-B (quasi-sober, core-compact, locally compact, Baire)

All five results are formalised. Two records are needed; the other three are corollaries that existing records
chain to.

## Records (staging/theory/sat-B/theorems/), each `kind: implication`, `status: lean`

| record id | hypotheses -> conclusion | declaration (namespace `TopologyByExample.SatB`) |
|---|---|---|
| quasi-sober-core-compact-implies-locally-compact | quasi-sober, core-compact -> locally-compact | `locallyCompact_of_quasiSober_coreCompact` |
| quasi-sober-locally-compact-implies-baire | quasi-sober, locally-compact -> baire | `baire_of_quasiSober_locallyCompact` |

Results-file items: [0] is the first record, [2] the second. No record is added for the rest, because they follow:
- [1] (core-compact, quasi-sober, not weakly-locally-compact): first record, then `locally-compact-implies-weakly-locally-compact`.
- [3] (not baire, core-compact, quasi-sober): first record, then second record.
- [4] (not baire, compact-open-basis, quasi-sober): `compact-open-basis-implies-locally-compact`, then second record.

## Lean
`lean/TopologyByExample/Wip/SatB.lean` builds clean (no errors, warnings or sorry; axioms propext, Classical.choice,
Quot.sound). It proves, for the Kolmogorov quotient `SeparationQuotient X`: open sets are saturated; preimages of compact
sets are compact; quasi-sober, core-compact, locally compact pass from X to the quotient (core-compact and
quasi-sober) or back (locally compact both ways); Baire passes back. It then combines these with the existing
`sober_of_quasiSober`, `locallyCompactSpace_of_sober_of_coreCompact`, `wellFilteredSpace_of_soberSpace` and
`baireSpace_of_locallyCompact_of_wellFiltered`.

## Differences from the results file
None. I did not use quasi-sober => well-filtered (T-F's), so these records do not depend on that parcel; if T-F
lands, the triage's chain `quasi-sober => well-filtered` plus the recorded well-filtered implications also gives
both, so these two records are then redundant-but-true (the integrator may keep or drop them).
No reference fields added (nothing checked in a reference copy).

## Resisted / unfinished
Nothing.

## Integrator actions
Copy the two records to `content/theorems/`, import `TopologyByExample.Wip.SatB` (or move the file into
`Theorems/`), run the generators.

## Files
- lean/TopologyByExample/Wip/SatB.lean
- staging/theory/sat-B/theorems/quasi-sober-core-compact-implies-locally-compact.md
- staging/theory/sat-B/theorems/quasi-sober-locally-compact-implies-baire.md
- notes/sat-sampling/batch-1/handbacks/B.md

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
