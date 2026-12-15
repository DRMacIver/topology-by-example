---
name: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is regular Hausdorff has a finite fundamental group
kind: implication
hypotheses:
- cardinality-aleph-one
- regular-hausdorff
conclusion: finite-fundamental-group
axioms:
- ~ch
status: lean
lean: TopologyByExample.ForbiddenTriples.T012
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T012 _ _ a1 h1 hn h2)
---
## Statement

Assume that the [continuum hypothesis](../axioms/ch.md) fails. If a space $X$ [has cardinality equal to $\aleph_1$](../properties/cardinality-aleph-one.md) and [is regular Hausdorff](../properties/regular-hausdorff.md), then $X$ [has a finite fundamental group](../properties/finite-fundamental-group.md).

## Proof

$X$ [is Hausdorff](regular-hausdorff-implies-t2.md), [has cardinality less than $\mathfrak{c}$](not-ch-cardinality-aleph-one-implies-cardinality-less-than-c.md), and [is totally path disconnected](t2-cardinality-less-than-c-implies-totally-path-disconnected.md). Thus $X$ [has a finite fundamental group](totally-path-disconnected-implies-finite-fundamental-group.md). $\blacksquare$

## Under CH

Under the [continuum hypothesis](../axioms/ch.md), [the circle](../spaces/circle/index.md) has cardinality equal to $\aleph_1$, does not have a finite fundamental group, and is regular Hausdorff.
