---
name: Anticompactness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: anticompact
status: lean
lean: TopologyByExample.AlexandroffDuplicate.anticompactSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[anticompact](../properties/anticompact.md) if and only if $X$ is anticompact.

## Proof

Compact subsets of $X$ give homeomorphic compact subsets of the inner copy. In the
other direction a compact subset of $D(X)$ projects to a compact subset of $X$, and if
this projection is finite then so is the original subset, since each fibre has two
points. $\blacksquare$
