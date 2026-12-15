---
name: Under failure of CH, a space that is a topological manifold with boundary does not have cardinality equal to $\aleph_1$
kind: implication
hypotheses:
- topological-manifold-with-boundary
conclusion: ~cardinality-aleph-one
axioms:
- ~ch
status: lean
lean: TopologyByExample.ForbiddenTriples.m2_1
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.m2_1 _ _ a1 h1 hn)
---
## Statement

Assume that the [continuum hypothesis](../axioms/ch.md) fails. If a space $X$ [is a topological manifold with boundary](../properties/topological-manifold-with-boundary.md), then $X$ [does not have cardinality equal to $\aleph_1$](../properties/cardinality-aleph-one.md).

## Proof

Suppose $|X|=\aleph_1$. Since the continuum hypothesis fails,
[$|X|<\mathfrak{c}$](not-ch-cardinality-aleph-one-implies-cardinality-less-than-c.md).
Take a chart at a point of $X$, which exists since $X$ is uncountable.
In positive dimension the open chart image in $H^n$ contains a
nondegenerate line segment in the positive last coordinate direction.
This would give at least $\mathfrak{c}$ points in $X$. Hence the
manifold has dimension zero. Every point then has an open singleton
as a chart domain, and each singleton must occur in the countable
basis. This contradicts $|X|=\aleph_1$. $\blacksquare$
