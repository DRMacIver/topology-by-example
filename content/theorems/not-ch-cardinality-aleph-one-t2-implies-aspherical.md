---
name: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff is aspherical
kind: implication
hypotheses:
- cardinality-aleph-one
- t2
conclusion: aspherical
axioms:
- ~ch
status: lean
lean: TopologyByExample.ForbiddenTriples.T006
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T006 _ _ a1 hn h1 inferInstance)
---
## Statement

Assume that the [continuum hypothesis](../axioms/ch.md) fails. If a space $X$ [has cardinality equal to $\aleph_1$](../properties/cardinality-aleph-one.md) and [is Hausdorff](../properties/t2.md), then $X$ [is aspherical](../properties/aspherical.md).

## Proof

$X$ [has cardinality less than $\mathfrak{c}$](not-ch-cardinality-aleph-one-implies-cardinality-less-than-c.md) and [is totally path disconnected](t2-cardinality-less-than-c-implies-totally-path-disconnected.md). Thus $X$ [is aspherical](totally-path-disconnected-implies-aspherical.md). $\blacksquare$

## Under CH

Under the [continuum hypothesis](../axioms/ch.md), [the sphere](../spaces/sphere/index.md) is not aspherical, has cardinality equal to $\aleph_1$, and is Hausdorff.
