---
name: An Alexandroff duplicate is compact iff the space is
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: compact
status: lean
lean: TopologyByExample.AlexandroffDuplicate.compactSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[compact](../properties/compact.md) if and only if $X$ is compact.

## Proof

The projection $p$ is a continuous surjection, so compactness passes to $X$.

Conversely, we show that for every compact $K\subseteq X$ and finite
$F\subseteq X$ the set $B(K,F)=p^{-1}(K)\setminus o[F]$ is compact.
Given an open cover, choose for each $x\in K$ a basic neighbourhood
$B(U_x,F_x)$ of $i(x)$ inside some member of the cover. Finitely many
$U_x$ cover $K$. The corresponding cover members miss at most the finitely
many outer points indexed by the union of the selected $F_x$. Cover these
remaining points individually. Taking $K=X$ and $F=\varnothing$ proves
the converse. $\blacksquare$
