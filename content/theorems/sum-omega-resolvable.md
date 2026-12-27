---
name: "ω-resolvability in disjoint sums"
kind: transfer
operator: sum
rule: iff-all
property: omega-resolvable
status: lean
lean: TopologyByExample.OmegaResolvableSpace.sum_iff
---
## Statement

A [disjoint sum](../operators/sum.md) is [ω-resolvable](../properties/omega-resolvable.md)
if and only if both summands are ω-resolvable.

## Proof

The two summands are open, so
[restriction](open-map-omega-resolvable-preimage.md) gives the forward implication.
Conversely, at each index take the union of the two dense sets
from the summands. These unions are dense and pairwise disjoint. $\blacksquare$
