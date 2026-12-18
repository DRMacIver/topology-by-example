# Proof guide for the 32-property projection

The namespace is `TopologyByExample.IndependentProjection`. In
[ProjectionSums](../../../lean/TopologyByExample/Theorems/ProjectionSums.lean),
`property X i` uses zero-based indices in the question's order. Lists of
generator labels and the individual switches use the question's one-based
numbers. An assignment satisfies `Occurs` when some topological space
in Lean's first universe gives exactly its 32 answers. No separation or
nonemptiness convention is imposed.

## What is proved

| Statement | Lean entry point |
| --- | --- |
| Every space satisfies 25 restrictions | [ProjectionBounds](../../../lean/TopologyByExample/Theorems/ProjectionBounds.lean) · `restrictions` |
| At most 2,187,288,576 full assignments occur | [ProjectionUpper](../../../lean/TopologyByExample/Theorems/ProjectionUpper.lean) · `card_occurs_le` |
| Widths two through seven and the 93.45% share | [ProjectionUpper](../../../lean/TopologyByExample/Theorems/ProjectionUpper.lean) · `Upper.width_counts`, `Upper.short_exclusion_share` |
| The three triples and three quadruples are minimal | [ProjectionSharp](../../../lean/TopologyByExample/Theorems/ProjectionSharp.lean) · the six `sharp_` theorems |
| Under CH at most 1,552,120,832 occur | [ProjectionCH](../../../lean/TopologyByExample/Theorems/ProjectionCH.lean) · `card_occurs_le_of_ch` |
| Every assignment on the chosen 17 coordinates occurs | [ProjectionFree](../../../lean/TopologyByExample/Theorems/ProjectionFree.lean) · `independent_seventeen`, `le_card_occurs` |
| Every minimal obstruction on the 28 sum coordinates has at most one normalised negative | [ProjectionSums](../../../lean/TopologyByExample/Theorems/ProjectionSums.lean) · `negative_card_le_one` |
| At least 29,908,928 full assignments occur | [ProjectionLower](../../../lean/TopologyByExample/Theorems/ProjectionLower.lean) · `Generators.lower_proved` |
| Under failure of CH at least 37,260,832 full assignments occur | [ProjectionLower](../../../lean/TopologyByExample/Theorems/ProjectionLower.lean) · `Generators.lower_nonCH` |
| 512 explicitly specified profiles on all 32 coordinates | [ProjectionLower](../../../lean/TopologyByExample/Theorems/ProjectionLower.lean) · `Generators.occurs_request`, `Generators.card_requests` |

The 17 coordinates are 2, 6, 8, 9, 10, 12, 15, 16, 19, 21, 22, 23, 25,
27, 28, 29 and 31. For each choice the remaining fifteen answers may vary.
This alone gives 131,072 distinct full profiles. The second, smaller
family specifies all 32 answers and tests the machinery of the larger
construction. The bounds cannot be added without a disjointness argument.

[ProjectionCount](../../../lean/TopologyByExample/Theorems/ProjectionCount.lean)
proves the arithmetic used to count bits in a packed truth table. For a
fixed residue $r$ modulo 32, each selected bit in position $32j+r$ contributes
$2^r$ modulo $2^{32}-1$. Restricting to one residue and undoing the shift
recovers its count since the length bound prevents wraparound. The kernel
checks the resulting finite calculations. The upper bound uses 22 active
coordinates and ten unconstrained bits. Under CH the proof adds six
implications. The [external calculation](../count.py) additionally finds
prime clauses and checks the projection from the larger catalogue. Equality
with that projection and the 797,342 count from catalogue profiles remain
external calculations.

## Which constructions are checked

[ProjectionLower](../../../lean/TopologyByExample/Theorems/ProjectionLower.lean)
proves that nine terms of the [construction table](../constructions.md)
can be combined freely. The entries below are the spaces used in Lean.

| Changes | Witness |
| --- | --- |
| 9 | Acyclic five-sheeted presentation complex |
| 14 | One point |
| 22 | $S^1 \times S^2$ |
| 25 | Suspension of the projective plane |
| 4 | Comb times $S^2$ |
| 2, 31 | Hilbert cube times $S^2$ |
| 6, 7, 26 | Long line |
| 13 | Prescribe a nonzero Euler characteristic in the final step |
| 28 | Double the final sum and interchange the copies |

The proofs are in [ProjectionPolyhedra](../../../lean/TopologyByExample/Theorems/ProjectionPolyhedra.lean),
[ProjectionComb](../../../lean/TopologyByExample/Theorems/ProjectionComb.lean)
and [ProjectionLong](../../../lean/TopologyByExample/Theorems/ProjectionLong.lean).
The last two choices need no initial summand.

### Further witnesses

The additional terms may overlap those nine choices. Each proof supplies
the entire input condition, including all unchanged answers.

| Changes | Construction | Proof |
| --- | --- | --- |
| 13, 30 | Suspended circles attached along a line, times a sphere | [ProjectionHomology](../../../lean/TopologyByExample/Theorems/ProjectionHomology.lean) |
| 25, 30 | Suspended projective planes in the same construction | [ProjectionHomology](../../../lean/TopologyByExample/Theorems/ProjectionHomology.lean) |
| 12 | Countable weak star with a two-sphere | [ProjectionStarInputs](../../../lean/TopologyByExample/Theorems/ProjectionStarInputs.lean) |
| 12, 16, 17, 26 | Real-indexed weak star with a two-sphere | [ProjectionStarInputs](../../../lean/TopologyByExample/Theorems/ProjectionStarInputs.lean) |
| 2 | Shrinking bouquet of cubes times a two-sphere | [ProjectionCubes](../../../lean/TopologyByExample/Theorems/ProjectionCubes.lean) |
| 4, 20 | Warsaw circle times a two-sphere | [ProjectionWarsaw](../../../lean/TopologyByExample/Theorems/ProjectionWarsaw.lean) |
| 19 | Finite-support subtree of the rigid dendrite, with a sphere attached | [ProjectionMeagre](../../../lean/TopologyByExample/Theorems/ProjectionMeagre.lean) |
| 5 and its combinations with 7, 15 or 27 | Attachments with a generic point or a class of indistinguishable generic points | [ProjectionOrderFinite](../../../lean/TopologyByExample/Theorems/ProjectionOrderFinite.lean) |
| 5, 7, 10 and three further order examples | Reverse naturals, countable ordinals in both orders, and a discrete antichain, each extended by generic points | [ProjectionOrderInfinite](../../../lean/TopologyByExample/Theorems/ProjectionOrderInfinite.lean) |
| 4, 5, 14, 21 and 4, 5, 21, 23 | Open extension of the ordinal example, with and without the sphere modification | [ProjectionBottom](../../../lean/TopologyByExample/Theorems/ProjectionBottom.lean), [ProjectionBottomSphere](../../../lean/TopologyByExample/Theorems/ProjectionBottomSphere.lean) |
| 5, 14, 15, 17 and 5, 15, 17, 23 | Open extensions using a large disjoint union of lines | [ProjectionBottomLines](../../../lean/TopologyByExample/Theorems/ProjectionBottomLines.lean), [ProjectionBottomSphere](../../../lean/TopologyByExample/Theorems/ProjectionBottomSphere.lean) |
| 5, 12, 14, 17 and 5, 12, 17, 23 | Open extensions using the weak star | [ProjectionBottomStar](../../../lean/TopologyByExample/Theorems/ProjectionBottomStar.lean) |
| 5, 14, 17 and 5, 17, 23 | Open extensions using a star with marked points on its arms | [ProjectionBottomBlockGroup](../../../lean/TopologyByExample/Theorems/ProjectionBottomBlockGroup.lean) |
| 32 | Countably many metric interval arms with a sphere at the hub | [ProjectionMetricStar](../../../lean/TopologyByExample/Theorems/ProjectionMetricStar.lean) |
| 16, 26 and 15, 16, 17, 26 | Metric stars of rigid dendrites, indexed by the reals and their power set | [ProjectionFanUniform](../../../lean/TopologyByExample/Theorems/ProjectionFanUniform.lean) |
| 8 and 8, 19, 21 | Two weak topologies on the rigid dendrite, each with a sphere attached | [ProjectionMeagreProfiles](../../../lean/TopologyByExample/Theorems/ProjectionMeagreProfiles.lean) |
| 1, 10, 27 and 1, 10, 16, 23, 27 | Countably many or continuum many arms with missing tips | [ProjectionMissing](../../../lean/TopologyByExample/Theorems/ProjectionMissing.lean) |
| 3, 9 and 3, 22 | Shrinking disk pages over an essential loop in a presentation complex or in the product of a circle and a sphere | [ProjectionBook](../../../lean/TopologyByExample/Theorems/ProjectionBook.lean) |
| 23 and 15, 17, 23 | Compact stars indexed by the countable ordinals and by the power set of the reals | [ProjectionFanCompact](../../../lean/TopologyByExample/Theorems/ProjectionFanCompact.lean) |
| 23, 27 | Compact interval star times a two-sphere | [ProjectionFanCylinder](../../../lean/TopologyByExample/Theorems/ProjectionFanCylinder.lean) |
| 23, 29 and 8, 29 | Stars of rigid dendrites using countable exceptions and a free ultrafilter | [ProjectionFilter](../../../lean/TopologyByExample/Theorems/ProjectionFilter.lean) |
| 3, 4, 20, 21 | One-point compactification of the two-sided long line | [ProjectionLoop](../../../lean/TopologyByExample/Theorems/ProjectionLoop.lean) |
| 4, 8, 21, 27 | Cone on the closed ordinal interval times a two-sphere | [ProjectionCone](../../../lean/TopologyByExample/Theorems/ProjectionCone.lean) |

The countable-exception argument also gives a [solution of TBE-OP-7823](../../../lean/TopologyByExample/OpenProblems/Resolved/ProjectionHedgehog.lean).
The existing hedgehog is locally arc connected and has uncountable tightness.
[ProjectionRadial](../../../lean/TopologyByExample/Theorems/ProjectionRadial.lean)
proves radiality by taking a sequence of points on distinct arms indexed
by the countable ordinals whenever uncountably many arms are occupied.

### Final adjustment

The final adjustment uses two connected components. Suspending a discrete
space of $d \ge 1$ points twice gives Euler characteristic $d$, and a third
suspension gives $2-d$. The spaces used for the adjustment are simply
connected compact CW complexes with torsion-free homology. For Euler
characteristic outside $\{0,1\}$ these spaces cannot be H-spaces.
[ProjectionNegative](../../../lean/TopologyByExample/Theorems/ProjectionNegative.lean)
gives the suspension argument. [ProjectionAttach](../../../lean/TopologyByExample/Theorems/ProjectionAttach.lean)
takes a product with a square and attaches the oscillating cylinder at a
point. This preserves the homotopy type and gives infinitely many orbits
and the fixed point property for homeomorphisms.

Choose such a component with Euler characteristic sufficiently negative
to avoid the finitely many clopen subspaces of the input. A second
component with Euler characteristic at least two can then give any
prescribed correction. Its Euler characteristic distinguishes it from
the first. Hence homeomorphisms preserve the distinguished component.
[ProjectionCorrection](../../../lean/TopologyByExample/Theorems/ProjectionCorrection.lean)
proves `Inputs.realise` this way. If the input lacks finite total rational
homology, vanishing was already ruled out and remains impossible.

## What remains conditional

[ProjectionAssembly](../../../lean/TopologyByExample/Theorems/ProjectionAssembly.lean)
defines `Inputs p`. A witness must have finitely many clopen subsets, the
27 specified signs and finite total rational homology unless change 13
is requested. The sum and final adjustment require no additional witnesses.

In [ProjectionGenerators](../../../lean/TopologyByExample/Theorems/ProjectionGenerators.lean)
the 51 terms split into blocks on 24 and five labels. The three fixed
negative answers are 11, 18 and 24. A set of changes is a union of terms
precisely if each selected label belongs to a term contained in the set.
The kernel count gives $1,209,184 \times 28$ profiles for the 49 terms,
and $1,615,252 \times 28$ after adding the two other terms.

* `Generators.lower_basic` proves the bound 33,857,152 assuming
  `Inputs (changes t)` for every `t` in `remaining basic`. Only (2, 20) remains.
* `Generators.lower_extended` and `Generators.over_one_percent` give 45,227,056
  and the strict one-percent inequality for `remaining extended`, which
  also asks for 26 and (26, 29).

[ProjectionFanUniform](../../../lean/TopologyByExample/Theorems/ProjectionFanUniform.lean)
proves the input for 26 under $\aleph_1<\mathfrak c$. The [original
proposal](../constructions.md) for (26, 29) fails radiality. No
additional axioms were introduced to supply missing inputs.

## Checking the proof

From a checkout with the pinned Mathlib cache, run

```sh
cd lean
lake build --wfail TopologyByExample.Theorems.ProjectionCH \
  TopologyByExample.Theorems.ProjectionFree TopologyByExample.Theorems.ProjectionLower \
  TopologyByExample.Theorems.ProjectionSharp
```

The independent check of the lists matched all 51 terms, both sets of
signs and both counts against [constructions.py](../constructions.py).
The earlier ten implication records and three new sum rules are at
`26232392f`. The external calculations are at `f890d577d`.

The formalisation checkpoint `b2582bc7e` has Lean tree `2b57fcfa21`.
The full warning-free build and the documented split environment lint
passed. The catalogue checker verified 27,135 claims and compared 5,824
decisions across six studies. The content, data, source package, tools and
tests are unchanged since `26232392f`, where the two-worker Python run
passed 2,080 tests with two optional skips.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
