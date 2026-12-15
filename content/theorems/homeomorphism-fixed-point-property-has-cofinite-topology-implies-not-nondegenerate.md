---
name: A space that has the homeomorphism fixed-point property and has the cofinite topology is degenerate
kind: implication
hypotheses:
- homeomorphism-fixed-point-property
- has-cofinite-topology
conclusion: ~nondegenerate
status: lean
lean: TopologyByExample.ForbiddenTriples.s11_1
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.s11_1 _ _ inferInstance inferInstance hn)
---
## Statement

If a space $X$ [has the homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md) and [has the cofinite topology](../properties/has-cofinite-topology.md), then $X$ [is degenerate](../properties/nondegenerate.md).

## Proof

Every permutation of $X$ is a homeomorphism, since it and its inverse
preserve the empty set and all sets with finite complement. Suppose
$X$ has at least two points. Take a maximal family of pairwise disjoint
two-element subsets of $X$, using Zorn's lemma since the union of a
chain of such families is again such a family. At most one point is left
over, as two unused points would give another pair.

If the pairs cover $X$, interchange the points of each pair. If one point
is left over, put it in a cycle of length three with the points of one
pair and interchange the points in each remaining pair. There is a pair
to use because $X$ has at least two points. Either construction gives
a homeomorphism without a fixed point, a contradiction. $\blacksquare$

## Examples

* [The one-point space](../spaces/one-point-space/index.md) has the cofinite topology and has the homeomorphism fixed-point property.
* [The cofinite topology on $\mathbb{R}$](../spaces/cofinite-reals/index.md) has the cofinite topology and is nondegenerate.
* [The unit interval](../spaces/unit-interval/index.md) has the homeomorphism fixed-point property and is nondegenerate.
