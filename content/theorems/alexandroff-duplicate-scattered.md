---
name: Scatteredness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: scattered
status: lean
lean: TopologyByExample.AlexandroffDuplicate.scatteredSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[scattered](../properties/scattered.md) if and only if $X$ is scattered.

## Proof

The inner copy inherits scatteredness. Conversely, if $X$ is scattered, every nonempty
subset of $D(X)$ either contains an isolated outer point or lies entirely in the
scattered inner copy, where it has a relatively isolated point. $\blacksquare$
