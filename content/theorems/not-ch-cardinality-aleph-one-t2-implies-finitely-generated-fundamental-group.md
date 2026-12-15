---
name: Under failure of CH, a space that has cardinality equal to $\aleph_1$ and is Hausdorff has a finitely generated fundamental group
kind: implication
hypotheses:
- cardinality-aleph-one
- t2
conclusion: finitely-generated-fundamental-group
axioms:
- ~ch
status: lean
lean: TopologyByExample.ForbiddenTriples.T007
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T007 _ _ a1 h1 hn inferInstance)
---
## Statement

Assume that the [continuum hypothesis](../axioms/ch.md) fails. If a space $X$ [has cardinality equal to $\aleph_1$](../properties/cardinality-aleph-one.md) and [is Hausdorff](../properties/t2.md), then $X$ [has a finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md).

## Proof

$X$ [has cardinality less than $\mathfrak{c}$](not-ch-cardinality-aleph-one-implies-cardinality-less-than-c.md), [is totally path disconnected](t2-cardinality-less-than-c-implies-totally-path-disconnected.md), and [has a finite fundamental group](totally-path-disconnected-implies-finite-fundamental-group.md). Thus $X$ [has a finitely generated fundamental group](finite-fundamental-group-implies-finitely-generated-fundamental-group.md). $\blacksquare$

## Under CH

Under the [continuum hypothesis](../axioms/ch.md), [the uncountable bouquet of circles](../spaces/uncountable-bouquet/index.md) has cardinality equal to $\aleph_1$, does not have a finitely generated fundamental group, and is Hausdorff.
