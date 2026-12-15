---
name: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff is totally path disconnected
kind: implication
hypotheses:
- cardinality-aleph-one
- t2
conclusion: totally-path-disconnected
axioms:
- ~ch
status: lean
lean: TopologyByExample.ForbiddenTriples.T666
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T666 _ _ a1 h1 inferInstance hn)
---
## Statement

Assume that the [continuum hypothesis](../axioms/ch.md) fails. If a space $X$ [has cardinality equal to $\aleph_1$](../properties/cardinality-aleph-one.md) and [is Hausdorff](../properties/t2.md), then $X$ [is totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

$X$ [has cardinality less than $\mathfrak{c}$](not-ch-cardinality-aleph-one-implies-cardinality-less-than-c.md). Thus $X$ [is totally path disconnected](t2-cardinality-less-than-c-implies-totally-path-disconnected.md). $\blacksquare$

## Under CH

Under the [continuum hypothesis](../axioms/ch.md), [the real line](../spaces/real-line/index.md) has cardinality equal to $\aleph_1$, is Hausdorff, and is not totally path disconnected.
