---
name: Weak σ-discreteness of duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
rule: iff-all
property: weakly-sigma-discrete
status: lean
lean: TopologyByExample.UncountableDuplicate.weaklySigmaDiscrete_iff
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ is [weakly σ-discrete](../properties/weakly-sigma-discrete.md)
if and only if $X$ is.

## Proof

A cover by discrete subspaces with closed finite initial unions
restricts to such a cover of $i(X)$.

Conversely, take such a cover $(D_n)$ of $X$. Use two successive
layers for each $n$, first $i(D_n)$ and then all the leaves over
$D_n$. Both layers are discrete. At the end of each pair the union
so far is $\pi^{-1}(\bigcup_{k\le n}D_k)$, which is closed. Halfway
through a pair the union is the previous closed union together with
$i(\bigcup_{k\le n}D_k)$, also closed since $i$ is a closed embedding.
The layers cover the duplicate. $\blacksquare$
