---
name: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff has a torsion-free fundamental group
kind: implication
hypotheses:
- cardinality-aleph-one
- t2
conclusion: torsion-free-fundamental-group
axioms:
- ~ch
status: lean
lean: TopologyByExample.ForbiddenTriples.T009
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T009 _ _ a1 h1 inferInstance hn)
---
## Statement

Assume that the [continuum hypothesis](../axioms/ch.md) fails. If a space $X$ [has cardinality equal to $\aleph_1$](../properties/cardinality-aleph-one.md) and [is Hausdorff](../properties/t2.md), then $X$ [has a torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

$X$ [has cardinality less than $\mathfrak{c}$](not-ch-cardinality-aleph-one-implies-cardinality-less-than-c.md) and [is totally path disconnected](t2-cardinality-less-than-c-implies-totally-path-disconnected.md). Thus $X$ [has a torsion-free fundamental group](totally-path-disconnected-implies-torsion-free-fundamental-group.md). $\blacksquare$

## Under CH

Under the [continuum hypothesis](../axioms/ch.md), [real projective $3$-space with an attached interval](../spaces/rp3-stick/index.md) has cardinality equal to $\aleph_1$, is Hausdorff, and does not have a torsion-free fundamental group.
