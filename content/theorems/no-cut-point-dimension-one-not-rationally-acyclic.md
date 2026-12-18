---
name: A circle retract obstructs rational acyclicity
kind: implication
hypotheses: [t2, normal, nondegenerate, connected, locally-path-connected, dim-at-most-one, ~has-cut-point]
conclusion: ~rationally-acyclic
status: lean
lean: TopologyByExample.PolishSpaces.not_rationally_acyclic_of_no_cutPoint
---
## Statement

A nondegenerate connected locally path connected normal Hausdorff space of
[covering dimension at most one](../properties/dim-at-most-one.md) without
a [cut point](../properties/has-cut-point.md) cannot be
[rationally acyclic](../properties/rationally-acyclic.md).

## Proof

There is a [circle retract](no-cut-point-circle-retract.md).
The inclusion followed by the retraction induces the identity on
$H_1(S^1;\mathbb Q)\cong\mathbb Q$. Thus the first rational homology
of the ambient space is nonzero. $\blacksquare$
