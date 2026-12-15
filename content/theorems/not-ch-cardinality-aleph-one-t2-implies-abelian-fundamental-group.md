---
name: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff has an abelian fundamental group
kind: implication
hypotheses:
- cardinality-aleph-one
- t2
conclusion: abelian-fundamental-group
axioms:
- ~ch
status: lean
lean: TopologyByExample.ForbiddenTriples.T005
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T005 _ _ a1 hn h1 inferInstance)
---
## Statement

Assume that the [continuum hypothesis](../axioms/ch.md) fails. If a space $X$ [has cardinality equal to $\aleph_1$](../properties/cardinality-aleph-one.md) and [is Hausdorff](../properties/t2.md), then $X$ [has an abelian fundamental group](../properties/abelian-fundamental-group.md).

## Proof

$X$ [has cardinality less than $\mathfrak{c}$](not-ch-cardinality-aleph-one-implies-cardinality-less-than-c.md) and [is totally path disconnected](t2-cardinality-less-than-c-implies-totally-path-disconnected.md). Thus $X$ [has an abelian fundamental group](totally-path-disconnected-implies-abelian-fundamental-group.md). $\blacksquare$

## Under CH

Under the [continuum hypothesis](../axioms/ch.md), [the theta graph](../spaces/theta-graph/index.md) does not have an abelian fundamental group, has cardinality equal to $\aleph_1$, and is Hausdorff.
