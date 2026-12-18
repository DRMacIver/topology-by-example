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
| The three triples and three quadruples are minimal | [ProjectionSharp](../../../lean/TopologyByExample/Theorems/ProjectionSharp.lean) · the six `sharp_` theorems |
| Six additional consequences of CH | [ProjectionCH](../../../lean/TopologyByExample/Theorems/ProjectionCH.lean) · `chRestrictions` |
| Every assignment on the chosen 17 coordinates occurs | [ProjectionFree](../../../lean/TopologyByExample/Theorems/ProjectionFree.lean) · `independent_seventeen` |
| Every minimal obstruction on the 28 sum coordinates has at most one normalised negative | [ProjectionSums](../../../lean/TopologyByExample/Theorems/ProjectionSums.lean) · `negative_card_le_one` |
| Every finite selection of the certified inputs gives the prescribed 32 answers | [ProjectionRealisation](../../../lean/TopologyByExample/Theorems/ProjectionRealisation.lean) · `realise` |

The 17 coordinates are 2, 6, 8, 9, 10, 12, 15, 16, 19, 21, 22, 23, 25,
27, 28, 29 and 31. For each choice the remaining fifteen answers may vary.
The restriction and construction counts are [external calculations](../README.md#reproduction).
The independence result and the construction family may give overlapping
sets of profiles.

## Which constructions are checked

The [family record](../../../content/profile-families/independent-projection.md)
specifies the changes and proof for every term in the [construction table](../constructions.md).
The initial construction used the following nine choices.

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

The proofs are in [ProjectionChoices](../../../lean/TopologyByExample/Theorems/ProjectionChoices.lean),
[ProjectionPolyhedra](../../../lean/TopologyByExample/Theorems/ProjectionPolyhedra.lean),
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
| 2, 20 | Two cones on a shrinking bouquet of higher spheres, wedged at the base and multiplied by a two-sphere | [ProjectionTwin](../../../lean/TopologyByExample/Theorems/ProjectionTwin.lean) |
| 26 | Metric star on $\aleph_1$ arms with a two-sphere, assuming $\aleph_1<\mathfrak c$ | [ProjectionFanUniform](../../../lean/TopologyByExample/Theorems/ProjectionFanUniform.lean) |
| 26, 29 | Rigid square arms with coherent neighbourhoods and a two-sphere, assuming $\aleph_1<\mathfrak c$ | [ProjectionBands](../../../lean/TopologyByExample/Theorems/ProjectionBands.lean) |

### Catalogue applications

The countable-exception argument also gives a [solution of TBE-OP-7823](../../../lean/TopologyByExample/OpenProblems/Resolved/ProjectionHedgehog.lean).
The existing hedgehog is locally arc connected and has uncountable tightness.
[ProjectionRadial](../../../lean/TopologyByExample/Theorems/ProjectionRadial.lean)
proves radiality by taking a sequence of points on distinct arms indexed
by the countable ordinals whenever uncountably many arms are occupied.

The rigid square arms also give [solutions of TBE-OP-11122 and
TBE-OP-11231](../../../lean/TopologyByExample/OpenProblems/Resolved/ProjectionEdge.lean).
[ProjectionEdge](../../../lean/TopologyByExample/Theorems/ProjectionEdge.lean)
refines the topology at one corner by allowing neighbourhoods to omit
the rest of the left edge. The positive-height part is dense, so regular
open neighbourhoods of the corner must meet the punctured edge. The corner is
the only point at which regular open sets fail to give a base. A
homeomorphism fixes it and acts trivially on its complement by rigidity
of the original compact space. The contraction in
[ProjectionBandSquare](../../../lean/TopologyByExample/Theorems/ProjectionBandSquare.lean)
preserves the complement of the punctured edge and gives small paths at
the corner. The connected punctured square is dense in the refinement,
which remains Hausdorff. This gives arc connectedness and local arc
connectedness with arcs in the sense of embeddings.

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

## Combining the inputs

[ProjectionAssembly](../../../lean/TopologyByExample/Theorems/ProjectionAssembly.lean)
defines `Inputs p`. A witness must have finitely many clopen subsets, the
27 specified signs and finite total rational homology unless change 13
is requested. The sum and final adjustment require no additional witnesses.

[ProjectionRealisation](../../../lean/TopologyByExample/Theorems/ProjectionRealisation.lean)
proves the combination rule for lists, including the empty list. The three
fixed negative answers are 11, 18 and 24. For every other label, the
reference answer changes precisely when some selected input lists it.
The catalogue checker verifies the initial signs, fixed indices, the
correspondence of coordinates with property definitions and the exact
statement of each input proof. There are 49 unconditional inputs.
The two proofs for (26) and (26, 29) assume failure of CH.
No assumption on the value of the power set of the first uncountable
cardinal is needed.

The proof of (2, 20) uses
[relative extension for high spheres](../../../lean/TopologyByExample/Theorems/ProjectionTwinExtension.lean)
to contract maps from finite-dimensional compacta, and a
[first visit to an apex](../../../lean/TopologyByExample/Theorems/ProjectionTwinObstruction.lean)
to rule out a contraction on any neighbourhood of the common point.
For (26, 29) the informal construction with unrestricted open thickenings
of spines fails radiality. The replacement uses
[coherent functions on countable ordinals](../../../lean/TopologyByExample/Theorems/ProjectionFilterScale.lean).
[ProjectionFilterTrace](../../../lean/TopologyByExample/Theorems/ProjectionFilterTrace.lean)
proves radiality by separating uncountable spine support, positive heights
approaching zero on uncountably many arms, and countable traces.

## Checking the proof

From a checkout with the pinned Mathlib cache, run

```sh
cd lean
lake build --wfail TopologyByExample.Theorems.ProjectionCH \
  TopologyByExample.Theorems.ProjectionFree TopologyByExample.Theorems.ProjectionRealisation \
  TopologyByExample.Theorems.ProjectionSharp \
  TopologyByExample.OpenProblems.Resolved.ProjectionHedgehog \
  TopologyByExample.OpenProblems.Resolved.ProjectionEdge
```

The library at `482c54bbe` (Lean tree `b2c6feadf2`) passed the full
warning-free build and lint. Follow the [catalogue and calculation
instructions](../README.md#reproduction) to check the correspondence
with the registered family and to reproduce the external calculations.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
