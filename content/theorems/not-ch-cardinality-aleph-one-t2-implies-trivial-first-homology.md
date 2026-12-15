---
name: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff has trivial first homology
kind: implication
hypotheses:
- cardinality-aleph-one
- t2
conclusion: trivial-first-homology
axioms:
- ~ch
status: lean
lean: TopologyByExample.ForbiddenTriples.T011
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T011 _ _ a1 h1 inferInstance hn)
---
## Statement

Assume that the [continuum hypothesis](../axioms/ch.md) fails. If a space $X$ [has cardinality equal to $\aleph_1$](../properties/cardinality-aleph-one.md) and [is Hausdorff](../properties/t2.md), then $X$ [has trivial first homology](../properties/trivial-first-homology.md).

## Proof

$X$ [has cardinality less than $\mathfrak{c}$](not-ch-cardinality-aleph-one-implies-cardinality-less-than-c.md) and [is totally path disconnected](t2-cardinality-less-than-c-implies-totally-path-disconnected.md). Thus $X$ [has trivial first homology](totally-path-disconnected-implies-trivial-first-homology.md). $\blacksquare$

## Under CH

Under the [continuum hypothesis](../axioms/ch.md), [the circle](../spaces/circle/index.md) has cardinality equal to $\aleph_1$, is Hausdorff, and does not have trivial first homology.
