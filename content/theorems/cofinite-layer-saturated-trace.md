---
name: 'Saturated subsets of a cofinite layer extension'
kind: general
concerns: {operators: [cofinite-layer], properties: [coherent]}
status: lean
lean: TopologyByExample.CofiniteLayer.saturated_iff
---
## Statement

Let $D$ be any set disjoint from a space $X$ and give $X\cup D$ the
[cofinite layer topology](../operators/cofinite-layer.md) with $D$ as
the added layer. A subset $S$ is [saturated](../glossary/specialisation-preorder.md)
if and only if $S\cap X$ is saturated in $X$.

## Proof

Every singleton in $D$ is closed, and $D$ is open. Thus a point of $D$
is comparable only to itself in the
[specialisation preorder](../glossary/specialisation-preorder.md).
The preorder on $X$ is the restriction of that on $X\cup D$, since $X$
has the subspace topology. Hence upward closure of $S$ is equivalent to
upward closure of $S\cap X$ in $X$. $\blacksquare$
