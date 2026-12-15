---
name: A space that has cardinality equal to $\aleph_1$ and is totally disconnected is not a topological manifold with boundary
kind: implication
hypotheses:
- cardinality-aleph-one
- totally-disconnected
conclusion: ~topological-manifold-with-boundary
status: lean
lean: TopologyByExample.ForbiddenTriples.T663
lean_proof: (fun hn ↦ @TopologyByExample.ForbiddenTriples.T663 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [has cardinality equal to $\aleph_1$](../properties/cardinality-aleph-one.md) and [is totally disconnected](../properties/totally-disconnected.md), then $X$ [is not a topological manifold with boundary](../properties/topological-manifold-with-boundary.md).

## Proof

$X$ [is not countable](cardinality-aleph-one-implies-uncountable.md). Thus $X$ [is not a topological manifold with boundary](topological-manifold-with-boundary-totally-disconnected-implies-countable.md). $\blacksquare$

## Examples

* Under CH, [the unit interval](../spaces/unit-interval/index.md) has cardinality equal to $\aleph_1$ and is a topological manifold with boundary.
* [The first uncountable ordinal](../spaces/omega-one/index.md) has cardinality equal to $\aleph_1$ and is totally disconnected.
* [The one-point space](../spaces/one-point-space/index.md) is a topological manifold with boundary and is totally disconnected.
