# π-Base coverage at b5abbce23

The pinned snapshot at `3e5220e8b1f35e3e48556b3ed31d2871dbfcec48` contains
227 spaces, 251 properties and 2,146 explicit traits. Run
`python -m topology_by_example.pibase_coverage --json` to audit the explicit
traits. Add `--deduced` to include consequences of the snapshot's own theorems.
Both reports use the canonical cross-identifiers. They distinguish conditional
examples and witness-specific results from universal facts about families.

| Measure | At 2f23e1730 | At b5abbce23 |
| --- | ---: | ---: |
| Spaces without cross-identifiers | 6 | 3 |
| Properties without cross-identifiers | 165 | 120 |
| Matching explicit traits | 989 | 1,310 |
| Conditional matches | 12 | 17 |
| Missing space | 42 | 14 |
| Missing property on a mapped space | 1,006 | 457 |
| Both identifiers present, proof outstanding | 95 | 346 |
| Opposite value proved | 2 | 2 |

The first count of five missing spaces used an indirect book crosswalk
for Novák's space. The direct audit counts that space separately. Its nine
explicit traits now match, as do all six for Brian's space and eight of
thirteen for Pol's space. Three constructions remain to be identified and
formalised in full, namely S172, S179 and S197.

Including deductions gives 54,502 claims, with 26,697 matches, 354 conditional
matches, 560 missing-space cases, 25,558 missing-property cases, 1,330 outstanding
proofs and three opposite values. Two explicit claims conflict with the
formal results, complete normality of the integer broom (S118, P14) and
perfect normality of the Michael–Bing space (S137, P15). The third conflict
is a consequence on S137 (P67). The source snapshot remains unchanged.
See the pinned differences in `data/crosswalks/content--sources/differences.yaml`.

## Validation

The generated input digest is
`4aa0c66dfa39083f844733ddabc3813cf821894a3b88a01478893446cb1add6d`.
Full pytest passed 1,598 tests including content, generated files and site
builds. The optional comparison against a separate π-Base clone was skipped.
The full warning-fatal Lean build passed (30,102 jobs). Lint reported missing
documentation on three local topology instances in the Pol modules. The
documentation was added for rechecking with the next integrated batch.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
