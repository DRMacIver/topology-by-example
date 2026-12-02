# Next study parcels: bounded audit of the remaining 598 patterns

Checkpoint update: batch 7 fulfilled all five Suslin targets. The long-plank
seed pilot is committed and reviewed, but its eight clients remain forecasts.
The remaining study now has 593 patterns; the audit below retains its original
598-pattern input and does not claim a fresh exhaustive search. Execution is paused.

**Original recommendation:** implement the compact Suslin product/cone package first;
then test the connected long-plank corkscrew package as one bounded construction
parcel. Keep Miller's global separator and CH assembly as the third option.
This changes dispatch priority, not the completion contract.

The saved report still records **1,077 candidates, 454 ZFC witnesses, 25 further
conditional resolutions, and 598 remaining**. This audit proves no new result
and credits no new resolution. It reads saved data, checks exact row membership,
and retrieves existing index records; it reruns neither search nor verification.

## Mechanical ranking

The following are the nearest unfinished strata, ranked by checked fraction.
The two checked columns are disjoint; the conditional column counts patterns
already resolved in at least one recorded consistent context.

| Stratum | Candidates | ZFC | Additional conditional | Remaining |
|---|---:|---:|---:|---:|
| Metrizable | 33 | 31 | 0 | 2 |
| Completely metrizable | 16 | 15 | 0 | 1 |
| Totally separated | 44 | 31 | 7 | 6 |
| Totally disconnected | 84 | 57 | 11 | 16 |
| Not connected | 298 | 218 | 21 | 59 |
| Perfectly normal | 74 | 56 | 3 | 15 |

All 56 saved strata and all 50 retained signed-combination lists were checked
by direct membership tests on the saved 28-bit patterns. The original reporter
retained 50 of 74 hypothetical obstruction tasks; this audit does not reconstruct
the other 24. Its largest retained clusters are:

| Signed combination | Remaining patterns |
|---|---:|
| Regular, not completely regular, locally connected | 70 |
| Not locally path connected, biconnected, not countably metacompact | 65 |
| Not locally connected, biconnected, no dispersion point | 63 |
| Not locally connected, biconnected, not countably metacompact | 51 |
| Not path connected, biconnected, not countably metacompact | 51 |
| Biconnected, no dispersion point, not countably metacompact | 48 |

These are overlapping target sets, **not established obstructions**. In
particular, neither a Miller example nor a regular connected corkscrew would
resolve its entire surrounding cluster. The saved missing-fact analysis has no
compatible completion recipe within its configured bounds.

The 2,828-entry index and six-entry candidate registry supply no overlooked
ready parcel: all six registered constructions are integrated and none of their
checked targets belongs to the remaining set. Earlier theorem-hunt forecasts
must therefore not be counted again.

## 1. Compact Suslin products and real-height cones — five conditional targets

Let S be the already constructed nondegenerate compact interval in the
nowhere-separable Suslin line, Q the existing Suslin Cantor cone, I the closed
real unit interval, T the closed topologist's sine curve, and J the indiscrete
pair. Here C is the **already registered `uniform-cone` operator**,
`TopologyByExample.UniformCone X`, with carrier `Option (X × Ioc (0:ℝ) 1)`.
Its height is bounded by one. It is not an unbounded real cone or a proposed
new topology. The intended profiles are:

| Construction | Exact prospective pattern |
|---|---|
| S × I | `1111111111100100000000000001` |
| S × T | `1111111111100000000000000001` |
| C(S) | `1111111111111100000000000001` |
| C(Q) | `1111111111111000000000000001` |
| C(S) × J | `0000011111111100000000000001` |

All five remain unresolved in the saved report. They use exactly the existing
`binary-souslin-tree` context, with no new topological existence premise and
no asserted formal implication from diamond. If all five are eventually checked,
the perfectly normal stratum would have ten remaining patterns instead of
fifteen. This is a forecast, not a verification result.

The substantial ingredients already exist:

- `Spaces/SuslinCantorCone.lean` defines `Height L`, proves compact connected
  locally connected pathless behaviour and `height_not_separable`, and supplies
  the compact perfectly normal non-locally-connected Q.
- `Theorems/PerfectlyNormalCompact.lean` proves `perfectlyNormalSpace_prod`
  with a second-countable compact factor and `perfectlyNormalSpace_image` for
  continuous surjections onto Hausdorff targets. Thus no general product
  normality theorem or perfect normality of S × S is needed.
- `UniformConePaths` supplies radial paths and `arcConnectedSpace`;
  `UniformConeLocalProperties` supplies `locallyConnectedSpace` and reflection
  of local path connectedness to the base. `UniformCone` retains the open
  positive cylinder and closed base copy. `UniformConeProduct` already proves
  the literal `collapse : X × unitInterval → UniformCone X`,
  `continuous_collapse`, and `surjective_collapse [Nonempty X]`.
- `SineCurves`, `IndiscreteFactorArcs`, and the canonical indiscrete-factor
  perfect-normality transfer cover the fixed factors and fifth client.

**Bounded implementation:** the two products use existing types and an existing
perfect-normality theorem; expose S as a reusable study witness and fill their
profile/record gaps. For the two cone clients, add the compactness and perfect
normality **transfer endpoints**, applying the existing continuous surjection
above to the compact product X × I. No new cone construction or quotient
surjection proof is needed. Complete their profiles and propagate the fifth
recipe using the existing indiscrete-factor transfers. Path projection to S prevents path connectedness in the products;
the metric factors contain nonconstant paths. The cone's positive cylinder
reflects the required failures of local connectivity, while its closed base
retains nonmetrizability. These are the profile proof obligations, not newly
accepted facts.

**Source boundary:** the existing audited correspondence is Handbook Chapter 6,
Proposition 3.8, pp. 251–252, and the tree/line results on pp. 266–268, recorded in
`notes/study-automation/batch-5/suslin-source-coverage.md`. Index entries
`hb_05_06-suslin-completion` and `hb_05_06-suslin-topology` locate the source.
The new five assembled profiles are not attributed to those passages. Willard
22B.2–3 is a useful caution: products of compact perfectly normal spaces need
not generally be perfectly normal; the already proved metric-factor hypothesis
is essential here.

## 2. Locally connected long-plank corkscrew — eight contingent clients

Replace the deleted ordinal plank in the existing DoubleJones construction by

`Y = ((OnePoint LongRay) × I) \ {(infinity, 1)}`,

with top edge `LongRay × {1}` and right edge `{infinity} × [0,1)`. Glue alternate
edges along the integer chain and retain the two ideal ends. The intended seed
profile is `1111010000100100000000000001`: regular Hausdorff, not functionally
Hausdorff, connected and locally connected, not path connected, and countably
metacompact. **This exact variant and profile are a proposed adaptation, not
an indexed source theorem.**

The exact eight intended clients are recorded in `targets.json`: independently
multiply by the indiscrete pair and/or add a singleton summand; optionally first
multiply by the existing Good manifold to force failure of countable
metacompactness. Four would be ZFC clients and four use `club-guessing-star`.
They all lie in the 70-pattern regular/not-completely-regular/locally-connected
cluster. No joint use of incompatible contexts is proposed.

**Bounded implementation and gate:** construct and prove the seed before
claiming any of the eight profiles. The genuine obligations are connectedness
and local connectedness at seams and ideal ends; equality of all continuous
real functions at the two ends; and a path barrier distinguishing a
finite-longitude adjacent-chart component. That component should be open and
sequentially closed, adapting `ClosedLongRay.isSeqClosed_range_coe`; prove this
rather than infer non-path-connectedness from a closed copy of the long ray.
A nonconstant function supported away from the glued edges supplies failure
of strong connectedness. Existing `DoubleJones` regularity and closed charts,
`TychonoffCorkscrew.ideal_values_eq`, `LongRay` boundedness/interval topology,
and `DoubleJonesProperties` reduce the other work. The finite-height region
has the required sigma-compact decomposition, with countably compact top-edge
complement, for the existing countable-metacompactness criterion.

This is a reusable local-connectivity transfer plus one concrete seed, not a
request for an unrestricted connectification theory. Recheck Willard
18G.1–4 (`willard_17_25-regular-not-functional`) against the edge identifications
before implementation. That passage concerns the ordinal plank; it does not
supply the new connectedness assertions. Willard 27C's generic path
connectification gives no regularity-preservation claim and is not a shortcut.

## 3. Miller — one source-backed CH target, still substantial assembly

The exact client remains `1111111111100000100100000101`. The 32-module support
checkpoint now proves the local curve/fresh-point extension and the dense
countable-composant-intersection obstruction to complete metrizability.
`notes/study-automation/miller-support.md` supersedes the older support-gap
paragraphs in the earlier recommendation.

The remaining parcel needs a **global connected-separator criterion**, followed
by CH enumeration/recursion and the final property-B and density arguments.
The local extension alone does not construct the final space. Use the existing
primary audit of Miller's Theorem 8, pp. 131–133, and index entry
`enc_d-21-miller`; changing to the separate MA/Rudin lead would discard much of
the retained implementation. The complete-metric twin
`1111111111100000100100000111` is not supplied by Miller and is not included in
any forecast here.

Miller retains a precise source-backed endpoint and substantial checked work,
but its measured direct payoff is one pattern. The Suslin package has five
specific clients using already checked separation theory, and the corkscrew
has an eight-client seed gate. That is why another open-ended global separator
attempt should not automatically receive the next dispatch.

The six remaining totally separated patterns are all scattered and not
zero-dimensional. The Encyclopedia G2 p. 350 entry names Rajagopalan, Solomon
and Terasawa, but does not establish the normality/countable-metacompactness
profiles needed for those six. Solomon is already integrated. No six-pattern
construction gain or impossibility claim is supported by that index entry;
leave a source-discrimination follow-up rather than launch another broad lane.

[The target list](targets.json) contains every exact client, hypothesis and distinct union;
[the input record](inputs.json) binds the source hashes and checks. The generated
rankings and retrieved index claims remain in the local audit workspace. There are **14 distinct prospective clients across
these three parcels, zero newly checked resolutions**. No Lean process, build,
test suite, construction search, or Git operation was run for this audit.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
