---
name: ω-boundedness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: omega-bounded
status: lean
lean: TopologyByExample.AlexandroffDuplicate.omegaBounded_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[ω-bounded](../properties/omega-bounded.md) if and only if $X$ is ω-bounded.

## Proof

The inner copy inherits ω-boundedness because it is closed. Conversely, let $X$ be
ω-bounded and $S\subseteq D(X)$ countable. Then $K=\overline{p[S]}$ is compact. The
projection has [compact preimages](alexandroff-duplicate-compact.md) of compact sets
and is continuous, so $p^{-1}(K)$ is closed and compact. It contains $\overline S$ as
a closed subset, giving compactness of $\overline S$. $\blacksquare$
