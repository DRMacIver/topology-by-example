---
name: 'A disjoint sum is nodec iff both summands are'
kind: transfer
operator: sum
rule: iff-all
property: nodec
status: lean
lean: TopologyByExample.NodecSpace.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ is [nodec](../properties/nodec.md)
if and only if both $X$ and $Y$ are.

## Proof

Each summand is a [subspace](subspace-nodec.md) of the sum.
Conversely, suppose both summands are nodec. A nowhere dense set in
the sum meets each open summand in a nowhere dense set there.
Hence its intersections with both summands are closed, so the set is closed. $\blacksquare$
