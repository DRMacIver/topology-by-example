---
name: Disjoint union is sequential iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: sequential
status: lean
lean: TopologyByExample.CompactHausdorff.sum_sequential_iff
---
## Statement

The [disjoint union](../operators/sum.md) $X \oplus Y$ is [sequential](../properties/sequential.md) if and only if both $X$ and $Y$ are sequential.

## Proof

A subset of $X \oplus Y$ is closed (respectively, sequentially closed) if and only if its traces in the clopen summands $X$ and $Y$ are closed (respectively, sequentially closed). $\blacksquare$
