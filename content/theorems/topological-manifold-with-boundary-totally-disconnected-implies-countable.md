---
name: A space that is a topological manifold with boundary and totally disconnected is countable
kind: implication
hypotheses:
- topological-manifold-with-boundary
- totally-disconnected
conclusion: countable
status: lean
lean: TopologyByExample.ForbiddenTriples.m1_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.m1_1 _ _ h1 inferInstance hn)
---
## Statement

If a space $X$ [is a topological manifold with boundary](../properties/topological-manifold-with-boundary.md) and [is totally disconnected](../properties/totally-disconnected.md), then $X$ [is countable](../properties/countable.md).

## Proof

The manifold is [discrete](topological-manifold-with-boundary-totally-disconnected-implies-discrete.md).
Every open singleton must itself occur in any basis. Since the
manifold has a countable basis, it has only countably many points. $\blacksquare$

## Examples

* [The unit interval](../spaces/unit-interval/index.md) is not countable and is a topological manifold with boundary.
* [The first uncountable ordinal](../spaces/omega-one/index.md) is not countable and is totally disconnected.
* [The one-point space](../spaces/one-point-space/index.md) is a topological manifold with boundary and is totally disconnected.
