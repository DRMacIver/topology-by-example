---
name: "Disjoint sums and σ-discrete spaces"
kind: transfer
operator: sum
rule: iff-all
property: sigma-discrete
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.sum_iff
---
## Statement

A [disjoint sum](../operators/sum.md) is [σ-discrete](../properties/sigma-discrete.md)
if and only if both summands are σ-discrete.

## Proof

Restricting a discrete cover from the sum gives discrete covers
of the summands.
Conversely, unite the two layers at each index. This gives
discrete layers since the summands are open. $\blacksquare$
