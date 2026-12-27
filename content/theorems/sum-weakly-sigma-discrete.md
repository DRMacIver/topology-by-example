---
name: "Disjoint sums and weakly σ-discrete spaces"
kind: transfer
operator: sum
rule: iff-all
property: weakly-sigma-discrete
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.sum_iff
---
## Statement

A [disjoint sum](../operators/sum.md) is [weakly σ-discrete](../properties/weakly-sigma-discrete.md)
if and only if both summands are weakly σ-discrete.

## Proof

Restricting a discrete cover from the sum gives discrete covers
of the summands, with closed initial unions.
Conversely, unite the two layers at each index. This gives
discrete layers since the summands are open.
An initial union is closed because its trace on each summand is a
closed initial union there. $\blacksquare$
