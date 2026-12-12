---
name: σ-compactness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: sigma-compact
status: lean
lean: TopologyByExample.AlexandroffDuplicate.sigmaCompactSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[σ-compact](../properties/sigma-compact.md) if and only if $X$ is σ-compact.

## Proof

A countable cover by compact sets of $D(X)$ projects to one of $X$. Conversely, the
projection has [compact preimages](alexandroff-duplicate-compact.md) of compact sets,
so pulling back a countable cover by compact sets of $X$ suffices. $\blacksquare$
