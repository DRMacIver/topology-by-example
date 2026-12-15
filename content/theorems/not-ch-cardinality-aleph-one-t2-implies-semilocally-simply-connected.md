---
name: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff is semilocally simply connected
kind: implication
hypotheses:
- cardinality-aleph-one
- t2
conclusion: semilocally-simply-connected
axioms:
- ~ch
status: lean
lean: TopologyByExample.ForbiddenTriples.T008
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T008 _ _ a1 h1 hn inferInstance)
---
## Statement

Assume that the [continuum hypothesis](../axioms/ch.md) fails. If a space $X$ [has cardinality equal to $\aleph_1$](../properties/cardinality-aleph-one.md) and [is Hausdorff](../properties/t2.md), then $X$ [is semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

$X$ [has cardinality less than $\mathfrak{c}$](not-ch-cardinality-aleph-one-implies-cardinality-less-than-c.md) and [is totally path disconnected](t2-cardinality-less-than-c-implies-totally-path-disconnected.md). Thus $X$ [is semilocally simply connected](totally-path-disconnected-implies-semilocally-simply-connected.md). $\blacksquare$

## Under CH

Under the [continuum hypothesis](../axioms/ch.md), [the Hawaiian earring](../spaces/hawaiian-earring/index.md) has cardinality equal to $\aleph_1$, is not semilocally simply connected, and is Hausdorff.
