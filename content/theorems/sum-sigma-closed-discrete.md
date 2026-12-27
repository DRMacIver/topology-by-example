---
name: "Disjoint sums and σ-closed-discrete spaces"
kind: transfer
operator: sum
rule: iff-all
property: sigma-closed-discrete
status: lean
lean: TopologyByExample.SigmaClosedDiscreteSpace.sum_iff
---
## Statement

A [disjoint sum](../operators/sum.md) is [σ-closed-discrete](../properties/sigma-closed-discrete.md)
if and only if both summands are σ-closed-discrete.

## Proof

Restricting a discrete cover from the sum gives discrete covers
of the summands, with closed layers.
Conversely, unite the two layers at each index. This gives
discrete layers since the summands are open.
Each of these unions is closed since each summand is closed and
the two layers are closed in their respective summands. $\blacksquare$
