---
name: Local relative compactness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: locally-relatively-compact
status: lean
lean: TopologyByExample.AlexandroffDuplicate.locallyRelativelyCompactSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[locally relatively compact](../properties/locally-relatively-compact.md) if and only
if $X$ is locally relatively compact.

## Proof

Closed compact neighbourhoods restrict to closed compact neighbourhoods on the closed
inner copy. Conversely, the projection has
[compact preimages](alexandroff-duplicate-compact.md) of compact sets. Thus if $K$ is
a closed compact neighbourhood of $x$, its preimage is a closed compact neighbourhood
of both points above $x$. $\blacksquare$
