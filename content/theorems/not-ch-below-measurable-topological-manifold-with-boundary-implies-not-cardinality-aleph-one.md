---
name: Under failure of CH, a space that has cardinality below every measurable cardinal and is a topological manifold with boundary does not have cardinality equal
  to $\aleph_1$
kind: implication
hypotheses:
- below-measurable
- topological-manifold-with-boundary
conclusion: ~cardinality-aleph-one
axioms:
- ~ch
status: lean
lean: TopologyByExample.ForbiddenTriples.T004
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T004 _ _ a1 inferInstance hn h2)
---
## Statement

Assume that the [continuum hypothesis](../axioms/ch.md) fails. If a space $X$ [has cardinality below every measurable cardinal](../properties/below-measurable.md) and [is a topological manifold with boundary](../properties/topological-manifold-with-boundary.md), then $X$ [does not have cardinality equal to $\aleph_1$](../properties/cardinality-aleph-one.md).

## Proof

$X$ [does not have cardinality equal to $\aleph_1$](not-ch-topological-manifold-with-boundary-implies-not-cardinality-aleph-one.md). $\blacksquare$

## Under CH

Under the [continuum hypothesis](../axioms/ch.md), [the unit interval](../spaces/unit-interval/index.md) has cardinality below every measurable cardinal, has cardinality equal to $\aleph_1$, and is a topological manifold with boundary.
